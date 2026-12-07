# Changelog

All notable project milestones are recorded here. Dates use America/New_York.

## [Unreleased]

### Five-tab shell and onboarding integration — `redhawks/flutter-review` (user-approved 2026-12-05)

Added

- Approved `Home / Courses / Calendar / Connect / More` shell with translated labels, per-tab back stacks, reselect-to-root, and a navigation rail at 840 px and wider.
- Agent 2 onboarding screens 0–0.7 merged and wired to the existing auth guard: signed-out users land on Welcome, `/sign-in?from=` links still work, unsafe return targets are dropped, and private routes stay protected after sign-out.
- More hub (5) with notifications bell, profile, progress, campus resources, tutoring, campus support, settings rows, help, and a confirmed sign-out (5.7).
- Honest Connect unavailable state (4) until Study Buddy APIs exist, and unavailable screens for Progress, Campus resources, Tutoring, and Help.
- Separate preview entry point `lib/main_preview.dart` with synthetic fixtures in `lib/preview/`, a labeled "PREVIEW · simulated data" banner, an index of every milestone screen by PDF ID, and simulated sign-in success/cancel/failure. `lib/main.dart` never imports it (enforced by a test).
- Flutter web platform files, used only to run the preview in a browser.
- 25 router tests: tab set and labels, back stacks, reselect, Arabic RTL tabs, wide rail, protected redirects, deep-link restoration, `/ask` and `/settings` compatibility, notification and Home course links, Connect and More unavailable states, sign-out cancel/confirm, onboarding happy path and cancellations, preview launch, and the production import graph.

Changed

- `/ask` stays routable inside the Courses tab; course detail now pushes it so Back returns to the course.
- `/settings` stays routable inside the More tab for existing callers.
- `/notifications` moved inside the shell. go_router 18 cannot push a tab route over a root-level page, so notification course links crashed before this change.

Fixed

- Dashboard "Coming up" header overflowed on narrow phones and at large text sizes.
- Ask Your Syllabus course picker overflowed with long course titles.
- More tile groups now paint ink feedback (a `Material` replaces a coloured `DecoratedBox`).

Verified

- Dependency resolution, `dart format` check, `flutter analyze --fatal-infos --fatal-warnings` (no issues), and `flutter test` (156 passed, 0 failed).
- `flutter build web -t lib/main_preview.dart` builds; screenshots captured from it with synthetic data only.
- Not verified: live Entra identity, live API, Firebase push, Android and iOS devices. No device SDKs or test identities were available, so preview and widget passes do not establish native flows.


### In progress

- Prompt 5 is paused at a verified partial checkpoint while the complete Flutter screen/control/navigation audit and implementation take priority.

### Audited

- Rendered and visually inspected all 19 approved design-reference pages.
- Inventoried 73 distinct layouts and every intended navigation/control flow in `FRONTEND-COMPLETION-CHECKLIST.md`.
- Corrected frontend progress from the prior feature-scaffolding estimate to 15% design-completion: 11 approximate layouts, 62 missing/not separate, and 0 fully fidelity/widget/navigation/screenshot verified.
- Flutter 3.50.2 analyzer passed with no issues; 10 baseline tests passed.

### Added

- Flutter design-system foundation derived from the approved PDF: crimson/surface palette, Inter typography, spacing/radius/target tokens, component themes, and accessible shared brand, button, language, and status controls.
- Official Inter 4.1 static fonts with OFL license, pinned release source, and SHA-256 provenance.
- Generated ARB localization with 315 matching English, Spanish, and Arabic keys, English fallback, persisted locale selection, reusable onboarding language selector, and app-wide delegate integration.
- Focused theme/locale/widget coverage for persistence, ARB parity, Arabic RTL, 200% text scaling, semantics, 48-pixel targets, and light/dark contrast.
- Complete Prompt 4 production RAG architecture/runbook with ingestion/query sequences, chunking, embedding, hybrid retrieval, citation, hallucination-prevention, security, API, testing, and operational contracts.
- Versioned Azure AI Search index definition and OAuth-based provisioning script, including tenant/course/document security filters, HNSW vector profile, semantic ranking fields, and non-retrievable vectors.
- Two automated Search index contract tests.
- Prompt 5 Azure deployment, Terraform, containers, GitHub Actions, and operations work started.
- Passwordless Azure managed-identity authentication for PostgreSQL with TLS/password safety validation and four automated policy tests.
- App Service-compatible worker liveness/readiness endpoints and hardened multi-stage API/worker Dockerfiles using non-root chiseled .NET runtime images.

### Changed

- `RedHawksBrand` now uses an accessible typographic fallback instead of implying that a generic school icon is the approved logo. The missing institution-authorized origami asset and usage provenance are documented explicitly.
- Authenticated syllabus-chat API with Entra JWT validation, immutable application identity claims, scope authorization, idempotent question submission, durable SSE answer replay, rate limiting, safe Problem Details, security headers, and PostgreSQL readiness checks.
- Fifteen backend tests: eight RAG application tests, five authenticated HTTP/SSE integration tests, and two Search index contract tests.

### Fixed

- Semantic chunks are now flushed before heading changes so evidence cannot inherit the wrong section label.
- Pathological long sentences and overlap tails can no longer exceed the configured hard token limit.
- Service Bus processor shutdown now stops processing before disposing the processor.

### Verified

- Flutter 3.50.2 / Dart 3.14.2 formatting and fatal analyzer checks passed; 20/20 unit and widget tests passed.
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

