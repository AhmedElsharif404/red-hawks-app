-- Red Hawks database roles and least-privilege grants
-- Run as the Azure PostgreSQL administrator after 001_full_schema.sql.
-- These are NOLOGIN group roles. Map Azure Entra database principals to them separately.

BEGIN;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'redhawks_migrator') THEN
        CREATE ROLE redhawks_migrator NOLOGIN BYPASSRLS;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'redhawks_api') THEN
        CREATE ROLE redhawks_api NOLOGIN NOBYPASSRLS;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'redhawks_worker') THEN
        CREATE ROLE redhawks_worker NOLOGIN NOBYPASSRLS;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'redhawks_auditor') THEN
        CREATE ROLE redhawks_auditor NOLOGIN NOBYPASSRLS;
    END IF;
END;
$$;

ALTER ROLE redhawks_migrator NOLOGIN BYPASSRLS;
ALTER ROLE redhawks_api NOLOGIN NOBYPASSRLS;
ALTER ROLE redhawks_worker NOLOGIN NOBYPASSRLS;
ALTER ROLE redhawks_auditor NOLOGIN NOBYPASSRLS;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA security, tenancy, identity_data, academics, coursework, documents,
    scheduling, notifications, ai, audit, integration FROM PUBLIC;

GRANT USAGE ON SCHEMA security, tenancy, identity_data, academics, coursework, documents,
    scheduling, notifications, ai, audit, integration
    TO redhawks_api, redhawks_worker;

GRANT USAGE ON SCHEMA audit, tenancy, identity_data, academics, coursework, documents,
    scheduling, notifications, ai
    TO redhawks_auditor;

-- Migration role owns application objects so forward migrations can alter them.
ALTER SCHEMA security OWNER TO redhawks_migrator;
ALTER SCHEMA tenancy OWNER TO redhawks_migrator;
ALTER SCHEMA identity_data OWNER TO redhawks_migrator;
ALTER SCHEMA academics OWNER TO redhawks_migrator;
ALTER SCHEMA coursework OWNER TO redhawks_migrator;
ALTER SCHEMA documents OWNER TO redhawks_migrator;
ALTER SCHEMA scheduling OWNER TO redhawks_migrator;
ALTER SCHEMA notifications OWNER TO redhawks_migrator;
ALTER SCHEMA ai OWNER TO redhawks_migrator;
ALTER SCHEMA audit OWNER TO redhawks_migrator;
ALTER SCHEMA integration OWNER TO redhawks_migrator;

DO $$
DECLARE
    object_record record;
BEGIN
    FOR object_record IN
        SELECT schemaname, tablename
        FROM pg_tables
        WHERE schemaname IN ('tenancy', 'identity_data', 'academics', 'coursework', 'documents', 'scheduling', 'notifications', 'ai', 'audit', 'integration')
    LOOP
        EXECUTE format('ALTER TABLE %I.%I OWNER TO redhawks_migrator', object_record.schemaname, object_record.tablename);
    END LOOP;

    FOR object_record IN
        SELECT schemaname, viewname
        FROM pg_views
        WHERE schemaname IN ('tenancy', 'identity_data', 'academics', 'coursework', 'documents', 'scheduling', 'notifications', 'ai', 'audit', 'integration')
    LOOP
        EXECUTE format('ALTER VIEW %I.%I OWNER TO redhawks_migrator', object_record.schemaname, object_record.viewname);
    END LOOP;

    FOR object_record IN
        SELECT n.nspname AS schema_name, p.proname AS function_name, pg_get_function_identity_arguments(p.oid) AS arguments
        FROM pg_proc p
        JOIN pg_namespace n ON n.oid = p.pronamespace
        WHERE n.nspname IN ('security', 'audit')
    LOOP
        EXECUTE format('ALTER FUNCTION %I.%I(%s) OWNER TO redhawks_migrator', object_record.schema_name, object_record.function_name, object_record.arguments);
    END LOOP;
END;
$$;

GRANT SELECT, INSERT, UPDATE ON
    identity_data.users,
    identity_data.external_identities,
    identity_data.user_tenant_memberships,
    identity_data.device_installations,
    identity_data.user_profile_photos,
    academics.terms,
    academics.courses,
    academics.instructors,
    academics.course_instructors,
    academics.office_hours,
    academics.enrollments,
    academics.course_meetings,
    documents.documents,
    documents.extracted_facts,
    documents.syllabi,
    coursework.grading_categories,
    coursework.assignments,
    coursework.assignment_completions,
    coursework.exams,
    scheduling.events,
    scheduling.event_overrides,
    notifications.notification_preferences,
    notifications.notifications,
    ai.chat_sessions,
    ai.chat_messages,
    ai.message_feedback,
    audit.privacy_requests
TO redhawks_api;

GRANT SELECT ON
    tenancy.tenants,
    identity_data.user_consents,
    academics.active_courses,
    academics.active_enrollments,
    documents.active_documents,
    documents.active_syllabi,
    coursework.active_assignments,
    coursework.active_exams,
    scheduling.active_events,
    notifications.active_notifications,
    ai.active_chat_sessions,
    ai.active_chat_messages,
    ai.message_citations,
    ai.retrieval_traces
TO redhawks_api;

GRANT SELECT ON
    documents.document_pages,
    documents.extraction_runs,
    documents.document_chunks
TO redhawks_api;

GRANT INSERT ON identity_data.user_consents TO redhawks_api;

GRANT INSERT ON
    audit.data_access_events,
    integration.outbox_messages
TO redhawks_api;

GRANT SELECT, INSERT, UPDATE, DELETE ON integration.idempotency_records TO redhawks_api;

GRANT SELECT ON
    tenancy.tenants,
    identity_data.users,
    identity_data.external_identities,
    identity_data.user_tenant_memberships,
    identity_data.device_installations,
    academics.terms,
    academics.courses,
    academics.enrollments,
    documents.documents,
    documents.syllabi,
    coursework.assignments,
    coursework.exams,
    scheduling.events,
    notifications.notification_preferences,
    ai.chat_sessions,
    ai.chat_messages
TO redhawks_worker;

GRANT UPDATE ON
    documents.documents,
    documents.syllabi,
    notifications.notifications,
    ai.chat_messages
TO redhawks_worker;

GRANT SELECT, INSERT, UPDATE ON
    documents.document_pages,
    documents.extraction_runs,
    documents.document_chunks,
    documents.extracted_facts,
    notifications.notifications,
    notifications.notification_deliveries,
    ai.chat_messages
TO redhawks_worker;

GRANT SELECT, INSERT ON
    ai.retrieval_traces,
    ai.message_citations
TO redhawks_worker;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    integration.outbox_messages,
    integration.inbox_messages,
    integration.job_leases
TO redhawks_worker;

GRANT INSERT ON audit.data_access_events TO redhawks_worker;

GRANT SELECT ON
    audit.audit_events,
    audit.data_access_events,
    audit.privacy_requests
TO redhawks_auditor;

REVOKE ALL ON ALL TABLES IN SCHEMA tenancy, identity_data, academics, coursework, documents,
    scheduling, notifications, ai, audit, integration FROM PUBLIC;

REVOKE ALL ON ALL FUNCTIONS IN SCHEMA security, audit FROM PUBLIC;
GRANT EXECUTE ON FUNCTION security.current_tenant_id() TO redhawks_api, redhawks_worker;
GRANT EXECUTE ON FUNCTION security.current_user_id() TO redhawks_api, redhawks_worker;
GRANT EXECUTE ON FUNCTION security.current_correlation_id() TO redhawks_api, redhawks_worker;

ALTER DEFAULT PRIVILEGES FOR ROLE redhawks_migrator IN SCHEMA tenancy, identity_data, academics,
    coursework, documents, scheduling, notifications, ai, audit, integration
    REVOKE ALL ON TABLES FROM PUBLIC;

ALTER DEFAULT PRIVILEGES FOR ROLE redhawks_migrator IN SCHEMA security, audit
    REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC;

COMMIT;

