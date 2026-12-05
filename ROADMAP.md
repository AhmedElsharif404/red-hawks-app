# Red Hawks delivery roadmap

Status legend: ✅ completed and verified · 🟡 in progress · ⬜ not started · 🔴 blocked/failed · 🔵 implemented, awaiting testing.

Percentages are weighted by remaining engineering and verification work, not file count. A phase cannot reach 100% until its documented build, test, security, and production gates pass.

## Progress snapshot — 2026-12-05

```text
Overall project           [████████░░░░░░░░░░░░] 42%
Current phase: Frontend   [██████░░░░░░░░░░░░░░] 30%
Current priority: shell + onboarding [████████████████████] 100% (user-approved 2026-12-05)
Frontend                  [██████░░░░░░░░░░░░░░] 30%
Backend                   [█████████████░░░░░░░] 64%
AI integration            [██████████████████░░] 90%
Database                  [█████████████████░░░] 85%
Security implementation   [█████████████░░░░░░░] 64%
Testing and QA            [███████████░░░░░░░░░] 53%
DevOps/deployment         [████░░░░░░░░░░░░░░░░] 18% (paused)
```

## Prompt checklist

### ✅ Prompt 1 — system architecture

- ✅ Context, container, component, deployment, infrastructure, security, database, and RAG diagrams.
- ✅ API contracts, sequence diagrams, ADRs, monitoring, CI/CD, test plan, and release gates.
- ✅ .NET 10 LTS production runtime decision.

### ✅ Prompt 2 — PostgreSQL

- ✅ Multi-tenant schema, forced RLS, audit, soft delete, privacy, outbox/inbox, chat, citation, and RAG tables.
- ✅ Roles/grants, due-date migration, verification SQL, and migration strategy.
- ✅ Embedded PostgreSQL execution and smoke verification.
- 🔵 Azure PostgreSQL version/extensions/role ownership, backup/restore, and production load validation are launch-environment gates.

### ✅ Prompt 3 — Flutter

- ✅ Feature-first Clean Architecture modules, Riverpod, routing, Dio, Freezed, secure auth/token storage, themes/dark mode.
- ✅ Android/iOS native hosts, syllabus upload/review, AI chat, notifications, accessibility-minded UI.
- ✅ Static analysis and 20 unit/widget tests at the Flutter foundation checkpoint.
- 🔵 Android and iOS release/device tests await platform toolchains, signing, Firebase, and real identity environments.

### ✅ Prompt 4 — production RAG

- ✅ Ingestion, semantic chunking, embeddings, strict extraction, hybrid vector/semantic search, grounded answers, citations, and refusals.
- ✅ Tenant/course authorization, malware/SHA gate, retrieval trace, outbox/inbox, Service Bus worker, idempotency foundations.
- ✅ Authenticated ASP.NET chat endpoints, durable SSE result delivery, safe errors, rate limits, security headers, and readiness check compile in Release.
- ✅ Eight application tests cover chunk determinism/bounds/sections and answer refusal/tenant/citation gates.
- ✅ Five HTTP integration tests cover authentication/scope, claim propagation, validation, `202` semantics, security headers, and SSE citations/final state.
- ✅ Versioned Azure AI Search index/provisioning contract and two contract tests.
- ✅ Production RAG architecture/runbook, API, database, security, testing, operations, and complete-source map.
- ✅ Full Release build (0 warnings/errors), formatting, 15 tests, and NuGet vulnerability audit pass.
- 🔵 Database RLS/pool, worker redelivery/DLQ, live Azure AI, load, resilience, and recovery gates await Prompt 5/6 infrastructure.

### 🔵 Prompt 5 — DevOps (paused by user)

- ⬜ Terraform modules and environment composition.
- 🔵 Hardened API/worker Dockerfiles implemented; local execution awaits Docker/Trivy tooling.
- ✅ Managed-identity PostgreSQL token authentication policy and App Service worker health surface compile; 19 backend tests pass.
- ⬜ GitHub Actions CI, security scanning, plans, deployments, approvals, and rollback.
- ⬜ Key Vault/App Service configuration, Azure resources, deployment and disaster-recovery scripts.

## 🟡 User-priority frontend completion and review

- ✅ Render and audit all 19 PDF design-reference pages.
- ✅ Inventory all 73 distinct main/secondary screen-state layouts, controls, states, and navigation flows in `FRONTEND-COMPLETION-CHECKLIST.md`.
- ✅ Compare the inventory with routes, widgets, controllers, repositories, tests, and approved changes.
- ✅ Add the PDF-derived design tokens, licensed Inter fonts, persisted English/Spanish/Arabic generated-localization foundation, Arabic RTL coverage, and accessible shared controls.
- 🔴 Add the approved origami logo after an institution-authorized source asset and redistribution provenance are supplied; the PDF raster is not an approved distributable asset.
- 🔵 Onboarding 0–0.7, the five-tab shell, the More hub (5), the sign-out confirmation (5.7), and an honest Connect unavailable state (4) are implemented on `redhawks/flutter-review` and were approved by the user on 2026-12-05. They are not merged to `main` yet. The remaining screens and sub-screens are still missing; see `HANDOVER.md` for the list.
- ⬜ Complete the remaining missing/incorrect screens and sub-screens without fake production data.
- ⬜ Wire every interactive control to intended behavior or navigation.
- ⬜ Verify logo, colors, typography, animation, light/dark mode, localization, responsiveness, and accessibility.
- ⬜ Complete loading, empty, error, success, and offline states.
- 🔵 Formatting, fatal analysis, and 156 unit/widget/navigation tests pass on the combined branch. Device integration tests were not run: no Android/iOS SDK, device, or test identity was available.
- 🔵 Milestone screenshots captured by PDF ID from the synthetic web preview (all nine onboarding layouts, the five tabs, Connect unavailable, and dark, Arabic RTL, Spanish and wide-layout views). The remaining layouts are pending.
- 🔵 Preview: `flutter run -d chrome -t lib/main_preview.dart --web-port 8787` from `red-hawks/apps/mobile`. Visual and functional approval received on 2026-12-05.

### ⬜ Prompt 6 — QA

- ⬜ Risk-based test strategy and traceability matrix.
- ⬜ Backend unit/integration/API/contract suites.
- ⬜ Flutter unit/widget/integration/accessibility suites.
- ⬜ Security, performance, resilience, and data-isolation automation.

### ⬜ Prompt 7 — security

- ⬜ FERPA data inventory, flows, retention, access/audit controls, and operational procedures.
- ⬜ STRIDE threat model and abuse cases.
- ⬜ OWASP MASVS/API/Top 10 and Azure security review with mitigations.
- ⬜ Encryption, identity, secrets, incident response, and residual-risk register.

### ⬜ Prompt 8 — CTO review and launch

- ⬜ Architecture, code, performance, cost, scalability, security, reliability, and operability review.
- ⬜ Missing features, technical debt, bottlenecks, and cost model.
- ⬜ Production readiness scorecard and final launch checklist.

## Immediate work queue

1. ✅ Save and verify the partial Prompt 5 checkpoint on GitHub.
2. ✅ Render/inspect all 19 pages and publish the 73-layout audit.
3. ✅ Build the design system/font/localization foundation and document the missing approved-logo provenance gate.
4. ✅ Five-tab shell, onboarding integration, More hub, and Connect unavailable state are done on `redhawks/flutter-review` and user-approved (2026-12-05). Merging to `main` needs a separate go-ahead.
5. ⬜ Implement and verify frontend gaps in reference order, capture screenshots, then stop for user approval.
6. ⬜ Resume Prompt 5 only after explicit approval.

