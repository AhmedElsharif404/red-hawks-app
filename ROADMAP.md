# Red Hawks delivery roadmap

Status legend: ✅ completed and verified · 🟡 in progress · ⬜ not started · 🔴 blocked/failed · 🔵 implemented, awaiting testing.

Percentages are weighted by remaining engineering and verification work, not file count. A phase cannot reach 100% until its documented build, test, security, and production gates pass.

## Progress snapshot — 2026-12-05

```text
Overall project           [██████████░░░░░░░░░░] 48%
Current phase: Prompt 5   [█░░░░░░░░░░░░░░░░░░░] 5%
Current prompt            [█░░░░░░░░░░░░░░░░░░░] 5%
Frontend                  [████████████████░░░░] 80%
Backend                   [█████████████░░░░░░░] 64%
AI integration            [██████████████████░░] 90%
Database                  [█████████████████░░░] 85%
Security implementation   [█████████████░░░░░░░] 64%
Testing and QA            [█████████░░░░░░░░░░░] 47%
DevOps/deployment         [██░░░░░░░░░░░░░░░░░] 10%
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
- ✅ Static analysis and 10 unit tests.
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

### 🟡 Prompt 5 — DevOps

- ⬜ Terraform modules and environment composition.
- ⬜ Dockerfiles and hardened runtime images.
- ⬜ GitHub Actions CI, security scanning, plans, deployments, approvals, and rollback.
- ⬜ Key Vault/App Service configuration, Azure resources, deployment and disaster-recovery scripts.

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

1. Define the production environment contract, Terraform state bootstrap, module boundaries, networking, identity, and private connectivity.
2. Implement hardened API/worker container builds and local validation.
3. Implement GitHub Actions CI/security/plan/deploy/rollback workflows with Azure OIDC and environment approvals.
4. Add deployment, migration, validation, backup/restore, DR, and AI Search scripts plus Prompt 5 operations documentation.

