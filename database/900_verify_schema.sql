-- Red Hawks post-deployment verification. Fails fast on security/schema drift.
-- Run after 001_full_schema.sql and 002_roles_and_grants.sql.

BEGIN;

DO $$
DECLARE
    missing_extensions text[];
BEGIN
    SELECT array_agg(required.name ORDER BY required.name)
    INTO missing_extensions
    FROM (VALUES ('citext'), ('pgcrypto'), ('btree_gist')) AS required(name)
    LEFT JOIN pg_extension e ON e.extname = required.name
    WHERE e.extname IS NULL;

    IF missing_extensions IS NOT NULL THEN
        RAISE EXCEPTION 'Missing required extensions: %', missing_extensions;
    END IF;
END;
$$;

DO $$
DECLARE
    required_tables text[] := ARRAY[
        'tenancy.tenants',
        'identity_data.users',
        'identity_data.user_tenant_memberships',
        'academics.courses',
        'academics.enrollments',
        'documents.documents',
        'documents.document_chunks',
        'documents.syllabi',
        'coursework.assignments',
        'coursework.exams',
        'scheduling.events',
        'notifications.notifications',
        'ai.chat_sessions',
        'ai.chat_messages',
        'audit.audit_events',
        'integration.outbox_messages',
        'integration.inbox_messages'
    ];
    table_name text;
BEGIN
    FOREACH table_name IN ARRAY required_tables LOOP
        IF to_regclass(table_name) IS NULL THEN
            RAISE EXCEPTION 'Required relation is missing: %', table_name;
        END IF;
    END LOOP;
END;
$$;

DO $$
DECLARE
    bad_tables text[];
BEGIN
    SELECT array_agg(format('%I.%I', n.nspname, c.relname) ORDER BY n.nspname, c.relname)
    INTO bad_tables
    FROM pg_class c
    JOIN pg_namespace n ON n.oid = c.relnamespace
    JOIN pg_attribute a ON a.attrelid = c.oid AND a.attname = 'tenant_id' AND NOT a.attisdropped
    WHERE n.nspname IN ('identity_data', 'academics', 'coursework', 'documents', 'scheduling', 'notifications', 'ai', 'audit', 'integration')
      AND c.relkind = 'r'
      AND format('%I.%I', n.nspname, c.relname) NOT IN (
          'audit.audit_events', 'integration.outbox_messages', 'integration.inbox_messages', 'integration.job_leases'
      )
      AND (NOT a.attnotnull OR NOT c.relrowsecurity OR NOT c.relforcerowsecurity);

    IF bad_tables IS NOT NULL THEN
        RAISE EXCEPTION 'Tenant table missing NOT NULL tenant_id or forced RLS: %', bad_tables;
    END IF;
END;
$$;

DO $$
DECLARE
    missing_policies text[];
BEGIN
    SELECT array_agg(format('%I.%I', n.nspname, c.relname) ORDER BY n.nspname, c.relname)
    INTO missing_policies
    FROM pg_class c
    JOIN pg_namespace n ON n.oid = c.relnamespace
    JOIN pg_attribute a ON a.attrelid = c.oid AND a.attname = 'tenant_id' AND NOT a.attisdropped
    WHERE c.relkind = 'r'
      AND c.relrowsecurity
      AND NOT EXISTS (
          SELECT 1 FROM pg_policy p
          WHERE p.polrelid = c.oid AND p.polname = 'tenant_isolation'
      );

    IF missing_policies IS NOT NULL THEN
        RAISE EXCEPTION 'RLS tables missing tenant_isolation policy: %', missing_policies;
    END IF;
END;
$$;

DO $$
DECLARE
    invalid_indexes text[];
    unvalidated_fks text[];
BEGIN
    SELECT array_agg(format('%I.%I', n.nspname, c.relname) ORDER BY n.nspname, c.relname)
    INTO invalid_indexes
    FROM pg_index i
    JOIN pg_class c ON c.oid = i.indexrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE n.nspname IN ('tenancy', 'identity_data', 'academics', 'coursework', 'documents', 'scheduling', 'notifications', 'ai', 'audit', 'integration')
      AND (NOT i.indisvalid OR NOT i.indisready);

    IF invalid_indexes IS NOT NULL THEN
        RAISE EXCEPTION 'Invalid or unready indexes: %', invalid_indexes;
    END IF;

    SELECT array_agg(conname ORDER BY conname)
    INTO unvalidated_fks
    FROM pg_constraint
    WHERE contype = 'f' AND NOT convalidated;

    IF unvalidated_fks IS NOT NULL THEN
        RAISE EXCEPTION 'Unvalidated foreign keys: %', unvalidated_fks;
    END IF;
END;
$$;

DO $$
BEGIN
    IF (SELECT rolbypassrls FROM pg_roles WHERE rolname = 'redhawks_api') THEN
        RAISE EXCEPTION 'redhawks_api must not bypass RLS';
    END IF;
    IF (SELECT rolbypassrls FROM pg_roles WHERE rolname = 'redhawks_worker') THEN
        RAISE EXCEPTION 'redhawks_worker must not bypass RLS';
    END IF;
    IF NOT (SELECT rolbypassrls FROM pg_roles WHERE rolname = 'redhawks_migrator') THEN
        RAISE EXCEPTION 'redhawks_migrator requires BYPASSRLS for controlled migrations';
    END IF;
    IF has_table_privilege('redhawks_api', 'audit.audit_events', 'SELECT') THEN
        RAISE EXCEPTION 'redhawks_api must not read immutable audit events';
    END IF;
    IF has_table_privilege('redhawks_api', 'academics.courses', 'DELETE') THEN
        RAISE EXCEPTION 'redhawks_api must not hard-delete course records';
    END IF;
    IF NOT has_table_privilege('redhawks_auditor', 'audit.audit_events', 'SELECT') THEN
        RAISE EXCEPTION 'redhawks_auditor must be able to read audit events';
    END IF;
END;
$$;

DO $$
DECLARE
    insecure_views text[];
BEGIN
    SELECT array_agg(format('%I.%I', n.nspname, c.relname) ORDER BY n.nspname, c.relname)
    INTO insecure_views
    FROM pg_class c
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE c.relkind = 'v'
      AND n.nspname IN ('academics', 'coursework', 'documents', 'scheduling', 'notifications', 'ai')
      AND NOT (COALESCE(c.reloptions, ARRAY[]::text[]) @> ARRAY['security_invoker=true']);

    IF insecure_views IS NOT NULL THEN
        RAISE EXCEPTION 'Views must use security_invoker=true so RLS applies: %', insecure_views;
    END IF;
END;
$$;

SELECT
    (SELECT count(*) FROM pg_tables WHERE schemaname IN ('tenancy', 'identity_data', 'academics', 'coursework', 'documents', 'scheduling', 'notifications', 'ai', 'audit', 'integration')) AS table_count,
    (SELECT count(*) FROM pg_indexes WHERE schemaname IN ('tenancy', 'identity_data', 'academics', 'coursework', 'documents', 'scheduling', 'notifications', 'ai', 'audit', 'integration')) AS index_count,
    (SELECT count(*) FROM pg_policies WHERE policyname = 'tenant_isolation') AS tenant_policy_count,
    (SELECT count(*) FROM pg_trigger WHERE NOT tgisinternal) AS application_trigger_count;

ROLLBACK;

