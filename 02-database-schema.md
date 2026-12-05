# Red Hawks Production PostgreSQL Schema

**Status:** Implementation baseline  
**Database:** Azure Database for PostgreSQL Flexible Server  
**Date:** 2026-12-05  
**Scale target:** 100,000+ registered students, institution-level multitenancy

## 1. Architectural decision

PostgreSQL is the authoritative system of record. The schema uses domain-owned PostgreSQL schemas, application-generated UUIDv7 identifiers, composite tenant foreign keys, enforced Row Level Security (RLS), optimistic concurrency, soft deletion, immutable audit metadata, and an outbox/inbox for reliable asynchronous processing.

The multi-tenant model is shared-database/shared-schema because it is operationally efficient at the initial scale. Every tenant-owned row carries `tenant_id`; cross-tenant references are prevented with composite foreign keys; RLS is forced as defense in depth. A contractually isolated institution can later receive a dedicated deployment without changing domain contracts.

Azure AI Search remains the production vector/hybrid retrieval index. `documents.document_chunks` stores authoritative chunk text, page provenance, ACL metadata, hashes, and search projection identifiers so the index can be rebuilt. PostgreSQL does not become a second, unsynchronized vector authority.

## 2. Deliverables and execution order

1. `001_full_schema.sql` - extensions, schemas, functions, tables, constraints, indexes, RLS, audit triggers, and active-record views.
2. `002_roles_and_grants.sql` - NOLOGIN group roles, ownership, least-privilege grants, public privilege revocation, and default privileges.
3. `900_verify_schema.sql` - post-deployment assertions for required relations, extensions, RLS, policies, indexes, foreign keys, roles, privileges, and view security.

Production automation runs the scripts with `ON_ERROR_STOP=1`, records the SHA-256 of each migration, and stops on any verification failure.

## 3. Database diagram

```mermaid
erDiagram
    TENANTS ||--o{ USER_TENANT_MEMBERSHIPS : contains
    USERS ||--o{ USER_TENANT_MEMBERSHIPS : joins
    USERS ||--o{ EXTERNAL_IDENTITIES : authenticates_with
    USER_TENANT_MEMBERSHIPS ||--o{ DEVICE_INSTALLATIONS : registers
    USER_TENANT_MEMBERSHIPS ||--o{ USER_CONSENTS : records

    TENANTS ||--o{ TERMS : defines
    TERMS ||--o{ COURSES : contains
    COURSES ||--o{ ENROLLMENTS : has
    USER_TENANT_MEMBERSHIPS ||--o{ ENROLLMENTS : receives
    COURSES ||--o{ COURSE_INSTRUCTORS : taught_by
    INSTRUCTORS ||--o{ COURSE_INSTRUCTORS : teaches
    INSTRUCTORS ||--o{ OFFICE_HOURS : offers

    USER_TENANT_MEMBERSHIPS ||--o{ DOCUMENTS : owns
    DOCUMENTS ||--o{ DOCUMENT_PAGES : contains
    DOCUMENTS ||--o{ EXTRACTION_RUNS : processed_by
    EXTRACTION_RUNS ||--o{ DOCUMENT_CHUNKS : produces
    EXTRACTION_RUNS ||--o{ EXTRACTED_FACTS : produces
    COURSES ||--o{ SYLLABI : versions
    DOCUMENTS ||--o{ SYLLABI : backs

    COURSES ||--o{ ASSIGNMENTS : has
    COURSES ||--o{ EXAMS : has
    ASSIGNMENTS ||--o{ ASSIGNMENT_COMPLETIONS : completed_by
    USER_TENANT_MEMBERSHIPS ||--o{ ASSIGNMENT_COMPLETIONS : records
    GRADING_CATEGORIES ||--o{ ASSIGNMENTS : groups

    USER_TENANT_MEMBERSHIPS ||--o{ EVENTS : owns
    COURSES ||--o{ EVENTS : scopes
    EVENTS ||--o{ EVENT_OVERRIDES : personalized_by

    USER_TENANT_MEMBERSHIPS ||--o{ NOTIFICATIONS : receives
    NOTIFICATIONS ||--o{ NOTIFICATION_DELIVERIES : attempts
    DEVICE_INSTALLATIONS ||--o{ NOTIFICATION_DELIVERIES : targets

    USER_TENANT_MEMBERSHIPS ||--o{ CHAT_SESSIONS : starts
    COURSES ||--o{ CHAT_SESSIONS : scopes
    CHAT_SESSIONS ||--o{ CHAT_MESSAGES : contains
    CHAT_MESSAGES ||--o| RETRIEVAL_TRACES : explains
    CHAT_MESSAGES ||--o{ MESSAGE_CITATIONS : cites
    DOCUMENT_CHUNKS ||--o{ MESSAGE_CITATIONS : supports
```

## 4. Schema boundaries and tables

### `tenancy`

| Table | Purpose | Important rules |
|---|---|---|
| `tenants` | Institution configuration and lifecycle | Unique active slug, time zone, data region, retention policy version, soft delete |

### `identity_data`

| Table | Purpose | Important rules |
|---|---|---|
| `users` | Global user profile linked to Entra subjects | Unique active email, verified-email consistency, locale/settings validation, soft delete |
| `external_identities` | Entra/Google federated subject links | Unique active `(issuer, subject)`, verified email consistency |
| `user_tenant_memberships` | Authoritative user-to-institution membership and role set | Unique `(tenant_id, user_id)`, hashed institutional ID, allowed roles only, RLS |
| `user_consents` | Append-only versioned consent evidence | No update/delete, policy version and occurred time retained |
| `device_installations` | iOS/Android installation and encrypted FCM token | Token stored envelope-encrypted plus SHA-256 for uniqueness; revocation tracked |
| `user_profile_photos` | Tenant-safe profile photo mapping | Composite user/document FKs prevent cross-tenant linking; one current photo |

`identity_data` is intentionally named instead of `identity` to avoid ambiguity with SQL identity-column syntax and tooling.

### `academics`

| Table | Purpose | Important rules |
|---|---|---|
| `terms` | Academic term boundaries | Unique code per tenant, valid date range |
| `courses` | Course/section in one term | Unique active `(tenant, term, code, section)`, optional external identity |
| `instructors` | Instructor directory entry | Tenant-safe email/external identifiers |
| `course_instructors` | Course-instructor many-to-many | Composite tenant FKs, controlled roles |
| `office_hours` | Course/instructor office-hour schedule | Valid time range, location or meeting URL, source-fact provenance |
| `enrollments` | User authorization relationship to a course | Unique active course/user, withdrawal invariants, composite tenant FKs |
| `course_meetings` | Recurring course meeting schedule | Valid weekday/time/date range |

An active enrollment is required by application authorization before course content, files, AI search, or citations are returned. The database RLS boundary isolates institutions; resource authorization isolates courses and users within a tenant.

### `documents`

| Table | Purpose | Important rules |
|---|---|---|
| `documents` | Blob metadata and processing lifecycle | 32-byte SHA-256, randomized private blob identity, malware state, legal-hold guard, 100 MB DB ceiling |
| `document_pages` | Page-level extracted text/layout/render mapping | Unique document/page, page hash and dimensions |
| `extraction_runs` | Versioned, retryable pipeline attempt | Unique attempt per document, valid state/progress/timing/failure state |
| `document_chunks` | Authoritative RAG chunk/provenance metadata | Unique run ordinal, page range, content hash, embedding/search projection metadata |
| `extracted_facts` | Structured facts with immutable source evidence | Fact type/schema JSON, confidence, review state, source pages/hash, correction chain |
| `syllabi` | Course syllabus versions | Unique course/version, one current approved syllabus, approval provenance |

Original PDFs stay in private Blob Storage. PostgreSQL stores location, hash, ETag, state, provenance, and policy fields. The API never treats a blob URL as proof of ownership.

### `coursework`

| Table | Purpose | Important rules |
|---|---|---|
| `grading_categories` | Confirmed grading weights | Positive bounded weight, stable ordinal, syllabus/fact provenance |
| `assignments` | Shared or personal course task | Explicit due-time kind prevents fake midnight/TBD times; course/personal ownership invariant |
| `assignment_completions` | Per-student completion and optional score | One row per user/assignment, completion timestamp consistency |
| `exams` | Quiz/exam/midterm/final | Explicit schedule kind, valid time range, source provenance |

`date_time`, `date_only`, `time_tbd`, and `unscheduled` are distinct states. This prevents the common data-quality defect of storing an unknown time as midnight.

### `scheduling`

| Table | Purpose | Important rules |
|---|---|---|
| `events` | Personal and derived calendar entries | Date/time or all-day invariant, recurrence, bounded reminders, one typed source |
| `event_overrides` | Student-specific override linked to original event | Source remains unchanged; one override per user/event |

Personal changes never rewrite extracted syllabus facts, assignments, or exams. Effective calendar projections combine the source event with a user override.

### `notifications`

| Table | Purpose | Important rules |
|---|---|---|
| `notification_preferences` | User channel/category and quiet-hour preferences | One row per tenant/user; complete quiet-hour tuple |
| `notifications` | In-app notification record | Recipient FK, opaque target, payload object, deduplication key, read/archive state |
| `notification_deliveries` | Per-channel/per-installation attempts | Unique attempt, delivery/failure state invariants, retry schedule |

The FCM payload contains only a generic message and opaque notification ID. Sensitive title/body content is fetched from `notifications` after authentication and authorization.

### `ai`

| Table | Purpose | Important rules |
|---|---|---|
| `chat_sessions` | Student/course-scoped conversation | Tenant/user/course FKs, retention, soft delete |
| `chat_messages` | User/assistant messages and model metadata | Ordered sequence, client idempotency ID, content hash, grounding/safety/token metadata |
| `retrieval_traces` | Append-only reproducibility metadata | Query/filter hashes, index name, selected chunk IDs/scores, latency; no raw hidden prompt |
| `message_citations` | Append-only answer-to-chunk citations | Citation IDs must reference existing authorized chunks/pages |
| `message_feedback` | One student rating per answer | Controlled rating/reason set and bounded comment |

Raw chain-of-thought is never requested or stored. Retrieval traces retain the minimum information required to reproduce and evaluate grounding.

### `audit`

| Table | Purpose | Important rules |
|---|---|---|
| `audit_events` | Append-only mutation metadata | Object/action/actor/changed-column list/row hash; no before/after FERPA row copy |
| `data_access_events` | Explicit reads/searches/exports/support access | Append-only purpose/result/record count and pseudonymous context |
| `privacy_requests` | Access/export/correction/deletion workflow | Due date, verification, holds, assignment, outcome and evidence |

Audit triggers hash the effective row and store changed column names, but intentionally do not duplicate row values. This limits sensitive-data replication and keeps correction/deletion workflows tractable.

### `integration`

| Table | Purpose | Important rules |
|---|---|---|
| `outbox_messages` | Transactional domain-event publication | At-least-once dispatch, lock, retry, DLQ state, correlation/causation |
| `inbox_messages` | Consumer deduplication | Consumer/message PK, processing result and expiry |
| `idempotency_records` | Safe replay of mobile mutations | Tenant/user/key uniqueness, request hash, encrypted optional response, expiry |
| `job_leases` | Distributed lease/fencing for singleton work | Expiry, heartbeat, monotonically increasing fencing token |

## 5. Multitenancy and RLS

### Request transaction pattern

The connection pool is safe only when tenant/user context is transaction-local:

```sql
BEGIN;
SET LOCAL app.tenant_id = '11111111-1111-4111-8111-111111111111';
SET LOCAL app.user_id = '22222222-2222-4222-8222-222222222222';
SET LOCAL app.correlation_id = '00-4bf92f...';

-- EF Core query/command here. Forced RLS rejects another tenant.

COMMIT;
```

Rules:

- Never use session-wide `SET` with a pooled connection; use `SET LOCAL` inside an explicit transaction.
- Tenant comes from a validated identity membership, never a body/query parameter.
- API and worker roles are `NOBYPASSRLS` and do not own tables.
- The worker sets tenant context from a signed/validated message envelope before opening the unit of work.
- The migrator is the only `BYPASSRLS` role. It is NOLOGIN and assigned only to the protected deployment principal.
- Active-record views use `security_invoker=true`, so the caller's RLS policies apply.

## 6. Index architecture

- Tenant-owned access indexes begin with `tenant_id`, followed by the equality filter, sort/range key, and stable ID when needed.
- Soft-deleted operational rows use partial indexes with `WHERE deleted_at IS NULL`, keeping hot indexes compact.
- Cursor feeds use stable descending sort pairs such as `(created_at DESC, id DESC)`.
- Separate `due_at` and `due_date` indexes preserve performance for precise and date-only coursework.
- Inbox/outbox dispatch indexes cover only undispatched/due rows.
- Hash indexes are implemented as B-tree indexes over fixed 32-byte `bytea`; PostgreSQL hash indexes are unnecessary.
- JSONB is used only for versioned, bounded metadata/evidence. Core query fields remain typed columns. GIN indexes are deferred until a measured query requires one.
- No vector index is created in PostgreSQL because Azure AI Search owns the search projection. If a disaster fallback is later approved, it gets a separate migration, fixed embedding dimensions, and versioned index.

Index changes on large production tables use `CREATE INDEX CONCURRENTLY` in a nontransactional migration step, followed by `ANALYZE` and query-plan verification.

## 7. Constraints and integrity

- Composite `(tenant_id, id)` alternate keys and composite foreign keys reject cross-tenant relationships at write time.
- Check constraints encode status vocabularies, paired fields, date/time order, approval/review requirements, hash sizes, JSON shapes, and soft-delete metadata.
- Partial unique indexes make uniqueness apply only to active soft-deleted records where replacement is valid.
- Append-only evidence tables reject `UPDATE` and `DELETE` with triggers.
- `row_version` increments on every update and backs ETag/`If-Match` optimistic concurrency.
- External integration identifiers are unique inside a tenant/source and never reused as primary keys.
- Hard cascade is limited to dependent technical records such as page/chunk rows. Core academic/user records use `RESTRICT` plus retention workflows.

Cross-row rules such as "grading category weights total 100%" are validated in the domain transaction and by a deferred verification query before import approval; a simple row check cannot safely express them.

## 8. Soft delete and retention

Soft-deletable records contain `deleted_at`, `deleted_by`, and `deletion_reason`. A delete command is an optimistic-concurrency update, not SQL `DELETE`. Operational queries use active views or explicit `deleted_at IS NULL` predicates.

Hard purge is a separate retention worker that:

1. Selects an approved privacy/retention job.
2. Verifies tenant policy, legal hold, FERPA/institution records requirements, and dependent records.
3. Revokes access immediately even if physical deletion must wait.
4. Deletes/rekeys Blob and Search projections before or with database purge according to the workflow state machine.
5. Uses small, idempotent batches with a fencing lease.
6. Records non-sensitive audit evidence and completion counts.

The application/API role has no hard-delete privilege on domain tables.

## 9. Auditing model

Mutation triggers cover high-value identity, course, enrollment, document, coursework, calendar, notification, chat, and privacy records. Each audit event contains:

- tenant and actor where available;
- action and object identity;
- changed column names;
- SHA-256 of the effective row for tamper evidence;
- correlation/request ID and transaction ID;
- no before/after field values.

Reads are not visible to row triggers. The application explicitly writes `audit.data_access_events` for document views/downloads, AI retrieval, grades, exports, bulk lists, and support access. Audit tables are append-only; the API cannot read them; a separate auditor role can.

Production should export audit streams to an approved immutable/long-retention destination and alert on bulk access, privilege changes, denied cross-scope access, and unusual exports.

## 10. Migration strategy

### 10.1 Source of truth

- EF Core migrations live with the .NET persistence model and generate reviewed SQL.
- These SQL files are the reviewed initial database contract and deployment baseline.
- Every applied migration is recorded with ID, assembly version, Git commit, SHA-256, applied time, and executor in the EF history plus deployment evidence.
- No application instance runs ad hoc `Database.Migrate()` at startup. A single protected migration job executes before slot swap.

### 10.2 Expand/contract sequence

1. **Preflight:** verify supported PostgreSQL version/extensions, backup/PITR health, free storage, replication/HA health, active long transactions, lock risk, and current migration checksum.
2. **Lock:** take a PostgreSQL advisory migration lock with a bounded wait.
3. **Expand:** add nullable columns/tables, compatible constraints, and new APIs. Use `NOT VALID` only when a large-table rollout requires it, then validate before completion.
4. **Index:** create large indexes concurrently outside the migration transaction; verify `indisvalid` and representative query plans.
5. **Deploy:** warm the new API/worker slot against the expanded schema, execute smoke tests, then swap.
6. **Backfill:** run throttled, checkpointed, idempotent background batches. Monitor WAL, locks, CPU, IOPS, and replica/backup health.
7. **Switch:** enable dual-read/write or feature flag, compare projections, then make the new field authoritative.
8. **Contract:** in a later release, after old mobile/server versions and jobs no longer use the old shape, remove compatibility code and destructive columns with explicit approval.

### 10.3 Rollback

- Application rollback swaps the App Service slot to the previous immutable image.
- Expand migrations remain backward compatible with the previous release, so rollback does not require down migrations.
- A failed destructive migration is recovered by point-in-time restore or a forward repair migration, never an automated `DROP`-based down migration.
- Before destructive contract changes, take and verify a restore point; rehearse the restore in staging; record expected RPO/RTO.

### 10.4 Partitioning thresholds

Do not partition prematurely. Monthly range partitioning is introduced when measured size/maintenance/retention needs justify it, likely for `audit_events`, `data_access_events`, `notifications`, `chat_messages`, and outbox history. The migration creates future partitions first, backfills in bounded windows, validates counts/hashes, then attaches/switches without a long blocking rewrite.

## 11. Verification and test evidence

The schema has been checked in two layers:

- PostgreSQL grammar parsing: the complete DDL parsed as 194 statements before later hardening additions; the current script is revalidated by execution.
- Embedded PostgreSQL execution: the complete schema and role/grant script applied successfully with local shims for Azure-provided `citext`/`pgcrypto`; a smoke transaction inserted tenant, user, membership, term, course, enrollment, document, syllabus, assignment, event, chat session, and chat message records. Foreign keys, check constraints, update triggers, audit triggers, RLS definitions, views, and grants were created. The smoke inserts produced 11 audit events.

The production pipeline must additionally run `900_verify_schema.sql` on Azure PostgreSQL, because extension availability, Entra principal mapping, private networking, HA, and Azure-specific configuration cannot be proven by an embedded engine.

## 12. Security considerations

- `primary_email`, provider emails, institutional identifiers, FCM tokens, chat content, and documents are FERPA/security-sensitive; API DTOs and logs are allowlisted.
- Institutional identifiers are stored as keyed/approved SHA-256 digests plus optional last four, not plaintext.
- FCM tokens and idempotent response payloads are application-layer envelope encrypted; key version supports rotation.
- Database encryption at rest and TLS are platform requirements. Secrets/connection credentials live in Key Vault; managed identity/Entra authentication is preferred.
- RLS does not replace endpoint resource authorization. Both are required and independently tested.
- SQL roles are NOLOGIN group roles. Azure Entra principals receive membership; only the protected migrator identity has `BYPASSRLS`.
- Public schema creation and public table/function privileges are revoked.
- Search, exports, downloads, support reads, and AI retrieval create explicit data-access audit events.

## 13. Testing strategy

- Apply every migration to an empty database and to a snapshot of the previous schema.
- Run contract/smoke inserts for every aggregate and state transition.
- Use two tenants and pooled connections to prove `SET LOCAL` RLS isolation and absence of tenant-context leakage.
- Attempt cross-tenant composite FKs and require failure.
- Attempt API-role hard deletes/audit reads and require denial.
- Test duplicate idempotency keys, outbox redelivery, inbox deduplication, and worker replay.
- Load production-scale synthetic rows; capture query plans for dashboard, course list, upcoming assignments/exams, calendar range, notification inbox, and chat history.
- Test migration lock contention, cancellation, interrupted backfill resume, invalid index detection, PostgreSQL failover, PITR, and search rebuild.
- Run schema drift verification after every Terraform/app deployment and nightly in read-only mode.

## 14. Production considerations

- Set connection pool limits per API/worker instance so App Service autoscale cannot exhaust PostgreSQL.
- Use PgBouncer transaction pooling only after verifying session-dependent features; the application uses transaction-local context and no prepared-session assumptions.
- Monitor storage, WAL, connections, lock waits, deadlocks, autovacuum, bloat, slow queries, index hit rate, and backup/PITR health.
- Tune autovacuum per high-churn tables such as outbox, delivery attempts, notifications, and chat messages.
- Retention workers remove expired inbox/idempotency/outbox history in bounded batches.
- Semester-start and finals-week load tests are release gates; read replicas are added only after indexes/projections/query design are proven insufficient.
- Schema owner and migrator privileges are never used by running application containers.

## 15. Complete source code

The database source is complete for this phase in the three SQL deliverables. Application EF Core entity mappings and migrations will mirror this contract when the backend implementation is generated; schema changes must pass the same RLS, privilege, constraint, migration, and smoke verification gates.

