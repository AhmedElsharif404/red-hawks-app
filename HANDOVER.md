# Red Hawks checkpoint handover

Checkpoint date: 2026-12-05 (America/New_York). Prompts 1–4 are complete at their documented verification levels. Prompt 5 is explicitly paused by the user at a safe partial checkpoint. Active work is the complete Flutter frontend audit/implementation/review against the approved 19-page PDF. Do not resume Prompt 5 without explicit user approval.

## Completed packages

- **Prompt 1 — architecture:** `01-system-architecture.md` contains the C4 views, database/RAG/security/deployment/infrastructure designs, sequences, API contracts, folder plan, release gates, observability, CI/testing plan, and ADRs. The design uses a modular ASP.NET API plus asynchronous workers, PostgreSQL row-level security, Azure Service Bus/outbox, Blob Storage, Azure AI Search, Azure OpenAI, managed identities, and zero-trust tenant scoping. The runtime decision is **.NET 10 LTS**, not the requested .NET 9, because .NET 9 reached end of support on 2026-11-10; deploying an unsupported runtime violates the production/security requirements.
- **Prompt 2 — database:** `02-database-schema.md` and `database/001_full_schema.sql`, `002_roles_and_grants.sql`, `003_rag_due_date_fact.sql`, and `900_verify_schema.sql` provide the multi-tenant schema, RLS, audit, soft-delete, outbox/inbox, privacy, chat, citation, and RAG structures. The base schema, roles/grants, verification script, smoke inserts, and audit behavior were executed successfully in embedded PostgreSQL (PGlite). Still required in the target Azure environment: run on the exact supported PostgreSQL major version, validate extensions and ownership/RLS under the real application and migration roles, test backups/PITR and restore, load/performance test indexes, and apply `003` after `001`/`002`.
- **Prompt 3 — Flutter:** `red-hawks/apps/mobile` is the feature-first Clean Architecture app with Riverpod, GoRouter, Freezed, Dio, Entra/AppAuth PKCE, Firebase messaging, secure storage, dark mode, syllabus review/upload, chat, and native Android/iOS hosts. The Flutter foundation checkpoint passed `flutter analyze --fatal-infos --fatal-warnings` and **20 tests** on Flutter 3.50.2 / Dart 3.14.2. Android release/device tests remain blocked by the absent Android SDK/emulator; iOS build/signing/device tests require macOS/Xcode and real signing/Firebase files. The integration sign-in test exists but was not executed on a device.

## Prompt 4 completed package

Landed and last compiled successfully as part of the Worker Release build (0 warnings, 0 errors):

- Domain/application RAG models and contracts, semantic page/heading/table-aware chunking, token budgets, strict prompts, ingestion orchestration, tenant/course authorization, retrieval and citation verification, and fail-closed refusals.
- Azure Blob malware-tag/SHA gate, Document Intelligence layout extraction, Azure OpenAI embeddings/structured extraction/grounded answers, Azure AI Search hybrid semantic-vector retrieval, PostgreSQL tenant sessions and RAG persistence.
- Explicit `due_date` fact support in `database/003_rag_due_date_fact.sql`.
- Retrieval trace persistence wired through `RagRetrievalAudit` into `ai.retrieval_traces`; selected evidence is resolved to stored chunk IDs.
- `PostgresChatRepository` with session ownership, idempotent client message IDs, pending assistant placeholders, and transactional `rag.answer.requested.v1` outbox messages.
- Managed-identity dependency registration in `RedHawks.Infrastructure/DependencyInjection.cs`.
- Worker outbox publisher, Service Bus consumer, inbox deduplication, retries/dead-lettering, and handlers for RAG answers and syllabus extraction.

Prompt 4 API and release milestone:

- `src/RedHawks.Api` now implements Entra JWT validation, immutable tenant/user claim extraction, scope authorization, chat session/question endpoints, durable persisted-result SSE, rate limits, safe Problem Details, security headers, liveness, and PostgreSQL readiness. API Release build passes with 0 warnings/errors.
- `RedHawks.Application.Tests` contains fifteen passing tests: eight chunking/grounded-answer tests, five authenticated HTTP/SSE integration tests, and two Search index contract tests.
- `04-rag-system.md` is the production architecture/runbook and complete source map.
- `search/syllabus-chunks.index.json` and `scripts/provision-search-index.ps1` define and deploy the versioned Azure AI Search projection using an OAuth token instead of an admin key.
- Full solution Release build passed with 0 warnings/errors, formatting verification passed, 15/15 tests passed, and the NuGet direct/transitive audit reported no vulnerable packages.

External Prompt 4 gates remain intentionally 🔵, not falsely marked verified: PostgreSQL RLS/pool tests, Service Bus redelivery/DLQ tests, live Azure AI contracts, golden RAG evaluation, load/resilience, and recovery. Prompt 5/6 must provide their environments and CI evidence.

## Prompt 5 paused checkpoint

Implemented and locally verified before the priority change:

- Managed-identity PostgreSQL access tokens through Npgsql's periodic password provider, with connection strings required to be passwordless and TLS-protected in Azure mode.
- Four policy tests for PostgreSQL authentication mode, password rejection, TLS enforcement, and invalid mode rejection.
- The queue worker now hosts App Service-compatible `/health/live` and PostgreSQL-backed `/health/ready` endpoints while retaining its background processors.
- Multi-stage API and worker Dockerfiles use exact .NET patch tags, Release publish, non-root UID 1654, port 8080, and chiseled runtime images.
- Full backend Release build passed with 0 warnings/errors; 19 tests passed.

Docker builds/scans are 🔵 because Docker, Trivy, Terraform, and Azure CLI are absent locally. Terraform, GitHub Actions, Azure resources, and deployment/DR scripts remain unstarted.

## Five-tab shell and onboarding milestone — approved 2026-12-05

Branch `redhawks/flutter-review` is the integration branch. It contains Agent 1's foundation (`f841ef6`), Agent 2's onboarding (`redhawks/flutter-onboarding`, `e49d577`), and the shell work below. The user gave visual and functional approval on 2026-12-05. `main` is untouched, merging needs a separate go-ahead, and DevOps stays paused.

What landed:

- `lib/app/app_shell.dart`: `Home / Courses / Calendar / Connect / More` with translated labels, preserved per-tab back stacks, reselect-to-root, and a navigation rail at 840 px and wider.
- `lib/core/routing/app_router.dart`: one router built from `appRoutes()`, refreshed by auth and onboarding state. Onboarding routes sit outside the shell. `/ask` lives in the Courses branch, `/notifications` in the Home branch, and `/settings` plus `/more/{progress,campus-resources,tutoring,help}` in the More branch.
- `lib/features/connect/` and `lib/features/more/`: the Connect unavailable state, the More hub, and unavailable screens.
- `lib/preview/` and `lib/main_preview.dart`: the separate preview with synthetic fixtures. `lib/main.dart` never imports it, and `test/core/routing/app_router_test.dart` fails if it ever does.

Run the preview from `red-hawks/apps/mobile`:

```powershell
flutter run -d chrome -t lib/main_preview.dart --web-port 8787
```

Then open `http://localhost:8787/` for the index, or jump straight to a screen with `?screen=<PDF id>&locale=en|es|ar&theme=light|dark&signIn=success|cancel|failure`, for example `http://localhost:8787/?screen=4&locale=ar&theme=dark`. Screen IDs are `0`, `0.1`, `0.2`, `0.3`, `0.3.1`, `0.4`, `0.5`, `0.6`, `0.7`, `1`–`5`, plus `course`, `ask`, `settings` and `notifications`. The banner's MENU link returns to the index. A static build also works: `flutter build web -t lib/main_preview.dart --no-web-resources-cdn`, then serve `build/web`.

Verified on the combined branch: dependency resolution, code generation (no changes), `dart format` check, `flutter analyze --fatal-infos --fatal-warnings`, and `flutter test` (156 passed). Screenshots named by PDF ID were captured from the web preview using synthetic data and kept outside Git in the workspace `review-artifacts/flutter-review/screenshots/`.

PDF audit of this milestone, screen by screen:

- Tab bar: matches (five tabs, crimson selection, mirrored in Arabic; rail on wide screens).
- 0 Welcome and 0.7 Choose language: match, apart from the missing approved origami logo (typographic fallback).
- 0.1, 0.2, 0.3, 0.3.1, 0.4, 0.6: match the layouts. Local password fields are intentionally replaced by hosted Entra hand-offs.
- 0.5 Optional preferences: matches, but has no back chevron.
- 1 Home, 2 Courses, 3 Calendar: still the earlier approximate screens. Home also shows "12:00 AM" beside "Time TBD" for date-only items, a pre-existing formatting bug.
- 4 Connect: honest unavailable state instead of the Study Buddy hawks (intentional).
- 5 More: structure matches. Taller 48 px rows push Sign out below the fold on a 390 × 844 phone, and the profile row shows the display name and an initial rather than a username and person icon.

Not verified (no SDKs, devices, or test identities were available): live Entra sign-in, registration and recovery; live API data; Firebase push; Android and iOS builds; device integration tests. Preview and widget passes do not establish these native flows.

Not yet implemented and deliberately shown as unavailable or combined:

- Connect 4.2–4.2.3 and 4.2a (Study Buddy) show an unavailable state until the Study Buddy APIs exist.
- Tutoring 4.1/4.1.1, Campus resources 4.3/4.3.1, Progress 5.2–5.2.3, and Help 5.6–5.6.2 open unavailable screens from More.
- Profile 5.1, Accessibility 5.3, Notification settings 5.4, and Privacy 5.5 rows open the existing combined `/settings` screen; their dedicated layouts are still missing.
- More-screen strings that have no ARB key yet live in `lib/app/l10n/shell_strings.dart` (English, Spanish, Arabic) and should move to the ARB catalogs.
- Files changed outside Agent 3's ownership, all small: `course_detail_screen.dart` (push `/ask`), `dashboard_screen.dart` (header overflow), `ai_chat_screen.dart` (course picker overflow), and the onboarding test harness (generated localization delegates).

## Previous frontend resume point

The visual/code audit is complete in `FRONTEND-COMPLETION-CHECKLIST.md`: 19/19 PDF pages inspected, 73 distinct layouts inventoried, 11 approximate route screens present but incomplete, 62 missing/not separate, and 0 fully design-matched plus widget/navigation/screenshot verified. The prior 80% was feature scaffolding. The design-system/localization foundation is now implemented and focused-tested; evidence-based frontend completion is 20% while feature screens, navigation, goldens, and native verification remain.

Flutter foundation on Flutter 3.50.2 / Dart 3.14.2:

- PDF-derived crimson, surface, spacing, radius, Inter typography, 48-pixel control, and light/dark component tokens are in `lib/core/theme/`.
- `lib/l10n/app_en.arb`, `app_es.arb`, and `app_ar.arb` contain the same 315 generated-localization keys. The authoritative generated import is `package:red_hawks_mobile/l10n/generated/app_localizations.dart`; `BuildContext.l10n` is available from `package:red_hawks_mobile/l10n/app_localizations_context.dart`.
- The reusable persisted locale API is `localeProvider`; onboarding and settings call `ref.read(localeProvider.notifier).setLanguage(AppLanguage.arabic)` or `.setLocale(const Locale('ar'))`. Unsupported or missing values fall back to English.
- Shared components are `RedHawksBrand`, `RedHawksPrimaryButton`, `RedHawksSecondaryButton`, `RedHawksLanguageSelector`, `RedHawksStatusView`, and `RedHawksErrorView`.
- Theme and locale preferences remain non-sensitive `SharedPreferences` values. Locale changes, Arabic RTL, ARB parity, 200% text scaling, brand semantics, control targets, and light/dark contrast have focused coverage.
- The approved origami LaGuardia Red Hawks logo source is still missing. Do not extract the raster image from the reference PDF. `assets/branding/README.md` records the required institution-supplied asset, permission, variants, usage rules, and provenance; the app uses a typographic fallback until then.
- Analyzer passed with no issues and 20 tests passed. Live Entra/API flows were not run because no test identity/environment credentials were supplied. Android device/release and iOS build/device gates remain external.

Foundation usage example:

```dart
final l10n = context.l10n;
await ref
    .read(localeProvider.notifier)
    .setLanguage(AppLanguage.spanish);

RedHawksPrimaryButton(
  label: l10n.welcomeGetStarted,
  onPressed: onGetStarted,
);
```

Resume in this order:

1. Use the shared foundation to implement the responsive `Home/Courses/Calendar/Connect/More` shell and feature screens; add the approved origami logo only after the missing provenance/permission package is supplied.
2. Implement screens in reference order, beginning with secure hosted-identity onboarding (do not recreate local passwords), then Home, Courses, Calendar, Connect/campus, and More.
3. Use API repositories and honest unavailable/empty/error states; never ship preview fixtures in production runtime paths.
4. Add widget/router/accessibility/golden/offline tests as each layout lands and checkpoint each reference-page group.
5. Capture screenshots named by reference ID; run Android/iOS integration gates where toolchains/credentials exist; stop for user review.

## Prompt 5 eventual resume point

Build the production Azure delivery package without changing the approved architecture:

1. Terraform bootstrap/state and reusable modules for networking, Front Door/WAF, App Service API/worker, PostgreSQL Flexible Server, Blob/Defender, Key Vault, Service Bus, Azure OpenAI, Document Intelligence, AI Search, Application Insights/Log Analytics, managed Prometheus/Grafana, private DNS/endpoints, alerts, and RBAC.
2. Hardened multi-stage API/worker Dockerfiles running as non-root with health checks and pinned base images/digests where release automation can maintain them.
3. GitHub Actions for PR verification, SAST/SCA/secrets/container/IaC scanning, Terraform plan, OIDC deployment, environment approvals, database migration, slot deployment/smoke/swap, mobile validation, and rollback.
4. Idempotent deployment, validation, migration, rollback, backup/restore, DR, and Search provisioning scripts.
5. `05-devops-deployment.md`, environment variable contract, cost/scale defaults, runbooks, tests, and updated repository documentation.

Never commit real subscription IDs, tenant IDs, domains, credentials, database passwords, Firebase files, or student data. Use variable examples containing only safe placeholders.

## Setup and verification commands

Run from the indicated directories. The temporary SDK used in the interrupted session was at `../work/dotnet/dotnet.exe` and is intentionally outside Git; install .NET SDK 10.0.404+ on a new machine.

```powershell
# Backend — from red-hawks/services/backend
dotnet restore RedHawks.slnx
dotnet build RedHawks.slnx -c Release --no-restore
dotnet test RedHawks.slnx -c Release --no-build
dotnet list RedHawks.slnx package --vulnerable --include-transitive

# Prompt 4 formatting and dependency gates
dotnet format RedHawks.slnx --verify-no-changes --no-restore
dotnet list RedHawks.slnx package --vulnerable --include-transitive

# Flutter — from red-hawks/apps/mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze --fatal-infos --fatal-warnings
flutter test
flutter run -d chrome -t lib/main_preview.dart --web-port 8787   # synthetic preview only
flutter test integration_test -d <android-device-id>

# Database — from repository root against an isolated database
psql "$env:RED_HAWKS_ADMIN_DATABASE_URL" -v ON_ERROR_STOP=1 -f database/001_full_schema.sql
psql "$env:RED_HAWKS_ADMIN_DATABASE_URL" -v ON_ERROR_STOP=1 -f database/002_roles_and_grants.sql
psql "$env:RED_HAWKS_ADMIN_DATABASE_URL" -v ON_ERROR_STOP=1 -f database/003_rag_due_date_fact.sql
psql "$env:RED_HAWKS_ADMIN_DATABASE_URL" -v ON_ERROR_STOP=1 -f database/900_verify_schema.sql
```

Required backend configuration names (values are deliberately absent): `ConnectionStrings__Postgres`; `AzureAi__OpenAiEndpoint`, `AzureAi__ChatDeployment`, `AzureAi__EmbeddingDeployment`, `AzureAi__EmbeddingDimensions`, `AzureAi__DocumentIntelligenceEndpoint`, `AzureAi__SearchEndpoint`, `AzureAi__SearchIndexName`, `AzureAi__SearchSemanticConfiguration`, `AzureAi__BlobServiceEndpoint`, `AzureAi__MalwareTagName`, `AzureAi__CleanMalwareTagValue`; all `Rag__*` properties in `RagOptions.cs`; `ServiceBus__FullyQualifiedNamespace`, `ServiceBus__TopicName`, `ServiceBus__SubscriptionName`, `ServiceBus__MaxConcurrentCalls`; and the planned API settings `Identity__Authority`, `Identity__Audience`, `Identity__TenantIdClaim`, `Identity__UserIdClaim`, `Identity__RequiredScope`.

Mobile compile-time values are listed in `red-hawks/apps/mobile/README.md`; release signing also needs `ANDROID_KEYSTORE_PATH`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, and `ANDROID_KEY_PASSWORD`. Keep all values outside Git.

External prerequisites: Azure subscription and Entra/External ID app registrations (Google federated through Entra), PostgreSQL, Blob Storage with Defender malware scanning, Document Intelligence, Azure OpenAI deployments, Azure AI Search semantic/vector index, Service Bus topic/subscription with duplicate detection/DLQ, Key Vault, Application Insights, Firebase project/APNs credentials, Android SDK/emulator, and macOS/Xcode for iOS.

## Remaining prompts

Continue in this exact order: **5 DevOps** (active); **6 QA** (unit, integration, API, UI, security, performance strategy and suites); **7 Security** (FERPA, OWASP Top 10, Azure threat/abuse/control/encryption/identity review and mitigations); **8 CTO review** (architecture, security, performance, cost, scalability, code, missing features/debt, and final production launch checklist). The authoritative wording is preserved in `PROJECT-REQUIREMENTS.md`.

## Files outside Git

No credentials, signing keys, student data, or uploaded syllabi are included. Local SDK/tool caches under the parent workspace `work/` are disposable and excluded. The original user PDF is copied to `references/`; native Firebase and signing files must be supplied securely at build time.
