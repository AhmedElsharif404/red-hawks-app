# Red Hawks — production Flutter mobile application

**Status:** implementation complete and statically validated  
**Baseline:** Flutter 3.50.2, Dart 3.14.2, Android 23+, iOS 15+  
**Source:** [`outputs/red-hawks/apps/mobile`](red-hawks/apps/mobile)

## Architectural Decision

The mobile client uses a feature-first Clean Architecture. UI widgets depend on Riverpod application state; application controllers depend on repository interfaces; data repositories depend on a single authenticated API client. Course, assignment, calendar, syllabus, chat, notification, and settings features do not call each other’s transport code.

Key decisions:

1. **Microsoft Entra ID owns authentication.** Both institutional and Google identities enter through the approved Entra user flow using Authorization Code + PKCE. The API accepts only access tokens, never ID tokens.
2. **Tokens use OS secure storage.** Access, refresh, and ID-token logout hints never enter shared preferences or logs. A failed refresh clears the session and causes the router to return to sign-in.
3. **Server projections are authoritative.** The client contains no demo or fallback academic data. Offline FERPA caches are not introduced without a separate retention, device-management, and threat-model decision.
4. **Academic time semantics are explicit.** Models distinguish instant, date-only, time-TBD, and unscheduled values; a missing time is never silently converted to midnight.
5. **Syllabus facts require confirmation.** The app uploads directly to a short-lived Azure Blob grant, polls the import job, then requires the student to approve cited facts before import.
6. **AI answers are streamed but evidence-gated.** The UI renders server-provided citations and explicitly identifies insufficient evidence. It never invents a date when the retrieval pipeline refuses an answer.
7. **Navigation is authorization-aware.** GoRouter guards all protected screens from the Riverpod authentication state and preserves independent bottom-navigation stacks.
8. **Configuration fails closed.** Missing identity/Firebase values, cleartext API URLs, or production localhost targets stop application bootstrap.

## Diagram

```mermaid
flowchart TD
    UI[Material UI screens] --> STATE[Riverpod controllers/providers]
    STATE --> PORTS[Repository interfaces]
    PORTS --> API[Dio API repositories]
    API --> INT[Bearer + correlation + version interceptor]
    INT --> RH[Red Hawks ASP.NET API]
    STATE --> SEC[Token manager]
    SEC --> KEY[Keychain / Android encrypted storage]
    API --> SAS[Scoped Azure Blob upload grant]
    STATE --> FCM[Firebase Messaging registration]
    RH --> SSE[Citation-grounded SSE answer stream]
    SSE --> STATE
```

## Folder Structure

```text
apps/mobile/
├── android/                         # hardened Android host and release signing
├── ios/                             # iOS host, push/keychain entitlements
├── integration_test/
│   └── sign_in_flow_test.dart
├── lib/
│   ├── app/                         # root app and stateful navigation shell
│   ├── core/
│   │   ├── auth/                    # secure token store and refresh mutex
│   │   ├── config/                  # validated compile-time configuration
│   │   ├── network/                 # Dio client, SSE, Problem Details mapping
│   │   ├── routing/                 # guarded GoRouter graph
│   │   ├── storage/                 # non-sensitive preferences only
│   │   └── theme/                   # accessible light/dark Material theme
│   ├── features/
│   │   ├── ai_chat/                 # session, question, SSE, citations
│   │   ├── assignments/             # list and optimistic-safe completion
│   │   ├── authentication/          # Entra/AppAuth PKCE
│   │   ├── calendar/                # bounded agenda and personal events
│   │   ├── courses/                 # course list/detail
│   │   ├── dashboard/               # term and upcoming work projection
│   │   ├── notifications/           # inbox, read state, FCM registration
│   │   ├── settings/                # privacy, locale, theme, deletion request
│   │   └── syllabus/                 # PDF upload, processing, fact review
│   ├── shared/                      # immutable domain DTOs and shared UI
│   └── main.dart
├── test/                            # unit/repository/theme/config tests
├── analysis_options.yaml            # strict analysis and async-safety lints
├── pubspec.lock                     # reproducible dependency graph
└── pubspec.yaml
```

## Database Changes

No additional database migration is introduced by the Flutter client. It consumes the production schema defined in:

- [`02-database-schema.md`](02-database-schema.md)
- [`database/001_full_schema.sql`](database/001_full_schema.sql)

The client relies on row-version/ETag values for assignment and preference concurrency, installation records for push delivery, syllabus import/fact records, chat sessions/messages/citations, and the audit/outbox model already defined there.

## API Contracts

| Mobile capability | Contract used |
|---|---|
| Bootstrap | `GET /api/v1/bootstrap` |
| Dashboard | `GET /api/v1/dashboard?from=&to=` |
| Courses | `GET /api/v1/courses`, `GET /api/v1/courses/{id}` |
| Assignments | `GET /api/v1/assignments` or course-scoped list; `PUT /assignments/{id}/completion` with `If-Match` |
| Calendar | `GET /calendar/events?from=&to=`, `POST /calendar/events` |
| Upload grant | `POST /courses/{id}/syllabi/uploads` with content length and SHA-256 |
| Blob upload | HTTPS `PUT` to server-issued scoped SAS; required headers only |
| Import | `POST /syllabi/uploads/{id}/complete`; status, review, and confirm endpoints |
| AI | Create chat session, post question with client message ID, consume SSE answer stream |
| Notifications | Inbox/read endpoints and device-installation registration |
| Settings/privacy | Preferences with `If-Match`; verified deletion request command |

All JSON is camelCase. Instants are UTC ISO 8601 values. Server failures are converted from `application/problem+json` to safe user messages; transport bodies, SAS URLs, tokens, chat text, grades, and document names are never logged.

## Security Considerations

- AppAuth system-browser flow with PKCE; no embedded password form or client secret.
- Entra issuer, client ID, API scope, redirect URIs, and Google federation hint are environment-controlled.
- Refresh is single-flight; a 401 is retried once only and then the authenticated session is invalidated.
- Android disables backup and cleartext traffic; release shrinking is enabled and debug signing is prohibited.
- iOS uses app-scoped Keychain access and explicit push entitlement configuration.
- PDF checks occur on both sides: the client enforces extension, size, PDF magic bytes, SHA-256, HTTPS upload target, and grant maximum; the server remains responsible for malware scanning and authoritative type validation.
- FCM permission is requested only when the student enables push. Payload design uses opaque IDs; authenticated API fetch supplies private content.
- User-generated AI text is rendered as plain text, not executable HTML or Markdown.
- Account deletion is a verified server workflow rather than destructive local deletion.

## Testing Strategy

Implemented mobile checks:

- Strict static analysis with warnings and infos treated as failures.
- Configuration validation tests for HTTPS and production host restrictions.
- Domain JSON round-trip and defaulting tests.
- AI SSE mapping tests for deltas, citations, grounded answers, and unknown grounding values.
- Syllabus client-validation tests for type and size rejection before network use.
- Theme-system validation.
- Device integration test for both institutional and Google sign-in entry points.

Verification result on 2026-12-05:

- Freezed/JSON generation: **pass**
- `flutter analyze --fatal-infos --fatal-warnings`: **pass, no issues**
- `flutter test --coverage`: **pass, 10/10**
- Android/iOS XML/plist parsing: **pass**
- Device integration execution: **pending CI device/emulator** because this Windows host has neither Android SDK/device nor an iOS signing host

## Production Considerations

Before store release, the university must approve/register the proposed `edu.cuny.lagcc.redhawks` application identifier and matching AppAuth redirect schemes. CI must inject real Entra and Firebase configuration, Android signing material, and Apple provisioning without committing them. Release gates must run Android and iOS builds, device integration suites, accessibility scans, dependency/license review, mobile application security testing, and staged-distribution smoke tests.

Operationally, mobile API compatibility must remain additive within `/api/v1`; minimum-supported-version enforcement should provide a safe upgrade screen; feature flags must fail closed; crash telemetry must be redacted; and alerting should distinguish identity, upload, SSE, notification, and general API failure rates.

## Complete Source Code

The complete generated and handwritten mobile source is in [`outputs/red-hawks/apps/mobile`](red-hawks/apps/mobile). Generated Freezed and JSON files are included so the handoff is reproducible, while build caches and binaries are intentionally excluded.
