# Red Hawks

Red Hawks is a production-oriented, mobile-first student-success platform for university students. It combines course and deadline management with a citation-grounded “Ask Your Syllabus” assistant.

## Repository map

- `01-system-architecture.md` — system architecture, diagrams, decisions, APIs, security, deployment, and release gates.
- `02-database-schema.md` and `database/` — PostgreSQL design, schema, roles/grants, migrations, and verification.
- `03-flutter-mobile-application.md` and `red-hawks/apps/mobile/` — Flutter application and native Android/iOS hosts.
- `red-hawks/services/backend/` — .NET 10 API, application/domain layers, Azure adapters, and asynchronous worker.
- `PROJECT-REQUIREMENTS.md` — original prompts in required order.
- `ROADMAP.md` — live checklist and evidence-based progress.
- `HANDOVER.md` — exact resume point, commands, prerequisites, and known gaps.
- `references/` — user-approved design reference material.

## Current status

Prompts 1–3 are complete at their documented verification level. Prompt 4 is in progress: the RAG core and durable worker path compile; authenticated API endpoints, automated RAG tests, and final Prompt 4 verification remain. See `ROADMAP.md` and `HANDOVER.md` before making changes.

## Quick start

Backend requires .NET SDK 10.0.404+ and external configuration supplied through environment variables or Key Vault references:

```powershell
cd red-hawks/services/backend
dotnet restore RedHawks.slnx
dotnet build RedHawks.slnx -c Release --no-restore
dotnet test RedHawks.slnx -c Release --no-build
```

Mobile requires Flutter 3.50.2+ / Dart 3.14.2+:

```powershell
cd red-hawks/apps/mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze --fatal-infos --fatal-warnings
flutter test
```

Detailed setup, configuration names, database commands, and external prerequisites are in `HANDOVER.md`.

## Security

Do not commit credentials, live environment files, signing material, Firebase service configuration, student data, or uploaded syllabi. Report suspected exposure privately and rotate affected credentials before further deployment work.

