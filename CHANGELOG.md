# Changelog

All notable project milestones are recorded here. Dates use America/New_York.

## [Unreleased]

### In progress

- Prompt 4 AI Search index contract, production documentation, and full verification.

### Added

- Authenticated syllabus-chat API with Entra JWT validation, immutable application identity claims, scope authorization, idempotent question submission, durable SSE answer replay, rate limiting, safe Problem Details, security headers, and PostgreSQL readiness checks.
- Thirteen backend tests: eight RAG application tests plus five authenticated HTTP/SSE integration tests covering claim propagation, authorization, validation, accepted-resource semantics, security headers, and final citation events.

### Fixed

- Semantic chunks are now flushed before heading changes so evidence cannot inherit the wrong section label.
- Pathological long sentences and overlap tails can no longer exceed the configured hard token limit.
- Service Bus processor shutdown now stops processing before disposing the processor.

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

