# Red Hawks checkpoint handover

Checkpoint date: 2026-12-05 (America/New_York). Development was paused at the user's request during Prompt 4. This repository root intentionally contains the architecture and database packages beside `red-hawks/`.

## Completed packages

- **Prompt 1 — architecture:** `01-system-architecture.md` contains the C4 views, database/RAG/security/deployment/infrastructure designs, sequences, API contracts, folder plan, release gates, observability, CI/testing plan, and ADRs. The design uses a modular ASP.NET API plus asynchronous workers, PostgreSQL row-level security, Azure Service Bus/outbox, Blob Storage, Azure AI Search, Azure OpenAI, managed identities, and zero-trust tenant scoping. The runtime decision is **.NET 10 LTS**, not the requested .NET 9, because .NET 9 reached end of support on 2026-11-10; deploying an unsupported runtime violates the production/security requirements.
- **Prompt 2 — database:** `02-database-schema.md` and `database/001_full_schema.sql`, `002_roles_and_grants.sql`, `003_rag_due_date_fact.sql`, and `900_verify_schema.sql` provide the multi-tenant schema, RLS, audit, soft-delete, outbox/inbox, privacy, chat, citation, and RAG structures. The base schema, roles/grants, verification script, smoke inserts, and audit behavior were executed successfully in embedded PostgreSQL (PGlite). Still required in the target Azure environment: run on the exact supported PostgreSQL major version, validate extensions and ownership/RLS under the real application and migration roles, test backups/PITR and restore, load/performance test indexes, and apply `003` after `001`/`002`.
- **Prompt 3 — Flutter:** `red-hawks/apps/mobile` is the feature-first Clean Architecture app with Riverpod, GoRouter, Freezed, Dio, Entra/AppAuth PKCE, Firebase messaging, secure storage, dark mode, syllabus review/upload, chat, and native Android/iOS hosts. The last completed mobile-only checkpoint passed `flutter analyze --fatal-infos --fatal-warnings` and **10 unit tests** on Flutter 3.50.2 / Dart 3.14.2. No mobile source changed after those checks, so they cover this Git checkpoint. Android release/device tests remain blocked by the absent Android SDK/emulator; iOS build/signing/device tests require macOS/Xcode and real signing/Firebase files. The integration sign-in test exists but was not executed on a device.

## Prompt 4 exact resume point

Landed and last compiled successfully as part of the Worker Release build (0 warnings, 0 errors):

- Domain/application RAG models and contracts, semantic page/heading/table-aware chunking, token budgets, strict prompts, ingestion orchestration, tenant/course authorization, retrieval and citation verification, and fail-closed refusals.
- Azure Blob malware-tag/SHA gate, Document Intelligence layout extraction, Azure OpenAI embeddings/structured extraction/grounded answers, Azure AI Search hybrid semantic-vector retrieval, PostgreSQL tenant sessions and RAG persistence.
- Explicit `due_date` fact support in `database/003_rag_due_date_fact.sql`.
- Retrieval trace persistence wired through `RagRetrievalAudit` into `ai.retrieval_traces`; selected evidence is resolved to stored chunk IDs.
- `PostgresChatRepository` with session ownership, idempotent client message IDs, pending assistant placeholders, and transactional `rag.answer.requested.v1` outbox messages.
- Managed-identity dependency registration in `RedHawks.Infrastructure/DependencyInjection.cs`.
- Worker outbox publisher, Service Bus consumer, inbox deduplication, retries/dead-lettering, and handlers for RAG answers and syllabus extraction.

Interrupted/not complete:

- `src/RedHawks.Api/Program.cs` was restored as a minimal buildable health endpoint after the authenticated API/SSE edit was interrupted. Implement JWT validation and immutable tenant/user claim resolution; POST chat-session and message routes; 202 response; durable/resumable SSE polling of the persisted assistant message; safe problem details; rate limiting; and readiness checks.
- Add safe configuration templates and validation for `Identity`, `AzureAi`, `Rag`, `ServiceBus`, and PostgreSQL. Current committed appsettings files contain no credentials and do not yet include those sections; production values must come from Key Vault/App Service references or environment variables.
- Add RAG automated tests. `tests/RedHawks.Application.Tests/UnitTest1.cs` is still the template. Required first tests: semantic chunk determinism/bounds/overlap/page citations; tenant filter enforcement; no-approved-syllabus refusal; weak-evidence refusal; forged-citation rejection; outbox idempotency; worker redelivery; and PostgreSQL/Azure Search contract tests.
- Rebuild the whole solution after the API wiring and run package-vulnerability scanning. Do not move to Prompt 5 until Prompt 4 tests and documentation are complete.

Checkpoint-only verification also rebuilt the restored API project in Release with **0 warnings and 0 errors**; it verifies compilation, not the missing Prompt 4 API behavior.

Start with `red-hawks/services/backend/src/RedHawks.Api/Program.cs`, then run the backend commands below.

## Setup and verification commands

Run from the indicated directories. The temporary SDK used in the interrupted session was at `../work/dotnet/dotnet.exe` and is intentionally outside Git; install .NET SDK 10.0.404+ on a new machine.

```powershell
# Backend — from red-hawks/services/backend
dotnet restore RedHawks.slnx
dotnet build RedHawks.slnx -c Release --no-restore
dotnet test RedHawks.slnx -c Release --no-build
dotnet list RedHawks.slnx package --vulnerable --include-transitive

# Last confirmed Prompt 4 build
dotnet build src/RedHawks.Worker/RedHawks.Worker.csproj -c Release

# Flutter — from red-hawks/apps/mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze --fatal-infos --fatal-warnings
flutter test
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

Continue in this exact order after Prompt 4: **5 DevOps** (Azure deployment, Terraform, Docker, GitHub Actions, secrets, App Service/PostgreSQL/Blob/Key Vault/Application Insights, deployment scripts); **6 QA** (unit, integration, API, UI, security, performance strategy and suites); **7 Security** (FERPA, OWASP Top 10, Azure threat/abuse/control/encryption/identity review and mitigations); **8 CTO review** (architecture, security, performance, cost, scalability, code, missing features/debt, and final production launch checklist). The authoritative wording is preserved in `PROJECT-REQUIREMENTS.md`.

## Files outside Git

No credentials, signing keys, student data, or uploaded syllabi are included. Local SDK/tool caches under the parent workspace `work/` are disposable and excluded. The original user PDF is copied to `references/`; native Firebase and signing files must be supplied securely at build time.
