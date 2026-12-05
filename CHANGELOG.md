# Changelog

All notable project milestones are recorded here. Dates use America/New_York.

## [Unreleased]

### In progress

- Prompt 5 remains paused while a runnable Flutter web demo and the complete Flutter screen/control/navigation implementation take priority.

### Demo foundation

- Added an explicit compile-time `RED_HAWKS_DEMO_MODE` that keeps production as the default, bypasses external identity/Firebase only in demo builds, and injects isolated sample repositories without credentials or student data.
- Added the Flutter web host and Red Hawks web/PWA metadata.
- Made syllabus PDF selection/upload byte-based so the workflow compiles for both browsers and native platforms.
- Demo API coverage now includes sign-in, dashboard, courses, assignment completion, calendar, preferences, notifications, syllabus review, and clearly labelled non-live AI response/citation behavior.
- Strict Flutter analysis passed, 10/10 tests passed, and the release web demo compiled successfully.

### Audited

- Rendered and visually inspected all 19 approved design-reference pages.
- Inventoried 73 distinct layouts and every intended navigation/control flow in `FRONTEND-COMPLETION-CHECKLIST.md`.
- Corrected frontend progress from the prior feature-scaffolding estimate to 15% design-completion: 11 approximate layouts, 62 missing/not separate, and 0 fully fidelity/widget/navigation/screenshot verified.
- Flutter 3.50.2 analyzer passed with no issues; 10 baseline tests passed.

### Added

- Complete Prompt 4 production RAG architecture/runbook with ingestion/query sequences, chunking, embedding, hybrid retrieval, citation, hallucination-prevention, security, API, testing, and operational contracts.
- Versioned Azure AI Search index definition and OAuth-based provisioning script, including tenant/course/document security filters, HNSW vector profile, semantic ranking fields, and non-retrievable vectors.
- Two automated Search index contract tests.
- Prompt 5 Azure deployment, Terraform, containers, GitHub Actions, and operations work started.
- Passwordless Azure managed-identity authentication for PostgreSQL with TLS/password safety validation and four automated policy tests.
- App Service-compatible worker liveness/readiness endpoints and hardened multi-stage API/worker Dockerfiles using non-root chiseled .NET runtime images.

### Changed

- Authenticated syllabus-chat API with Entra JWT validation, immutable application identity claims, scope authorization, idempotent question submission, durable SSE answer replay, rate limiting, safe Problem Details, security headers, and PostgreSQL readiness checks.
- Fifteen backend tests: eight RAG application tests, five authenticated HTTP/SSE integration tests, and two Search index contract tests.

### Fixed

- Semantic chunks are now flushed before heading changes so evidence cannot inherit the wrong section label.
- Pathological long sentences and overlap tails can no longer exceed the configured hard token limit.
- Service Bus processor shutdown now stops processing before disposing the processor.

### Verified

- Full backend Release build: 0 warnings and 0 errors.
- `dotnet format --verify-no-changes`: passed.
- Backend tests: 15 passed, 0 failed, 0 skipped.
- NuGet direct/transitive vulnerability audit: no vulnerable packages reported.
- Partial Prompt 5 backend checkpoint: full Release build passed with 0 warnings/errors and 19/19 tests passed.

## [0.4.0-checkpoint] — 2026-12-05

### Added

- Production RAG domain/application pipeline, semantic chunking, strict prompts, hybrid Azure AI Search retrieval, evidence/citation verification, and fail-closed refusals.
- Azure Blob malware/SHA gate, Document Intelligence extraction, Azure OpenAI gateway, PostgreSQL RAG/chat persistence, retrieval traces, and due-date fact migration.
- Transactional outbox publisher, Service Bus RAG processor, inbox deduplication, retry, and dead-letter handling.
- Repository handover and original requirements; approved screen reference preserved under `references/`.

### Verified

- Worker Release build: 0 warnings, 0 errors.
- Restored minimal API Release build: 0 warnings, 0 errors.

## [0.3.0] — 2026-12-05

- Completed Flutter application package with feature-first Clean Architecture, native Android/iOS hosts, dark mode, Entra/AppAuth PKCE, Firebase messaging integration points, syllabus workflow, and grounded chat UI.
- Flutter analyzer passed with fatal infos/warnings enabled; 10 unit tests passed.

## [0.2.0] — 2026-12-05

- Added production PostgreSQL architecture, full schema, roles/grants, RLS, auditing, soft deletion, privacy, outbox/inbox, and verification scripts.
- Executed base schema and verification smoke checks in embedded PostgreSQL.

## [0.1.0] — 2026-12-05

- Added complete system architecture package, diagrams, API contracts, security/deployment design, ADRs, testing/monitoring strategy, and .NET 10 LTS runtime decision.

