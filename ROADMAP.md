# Red Hawks delivery roadmap

Status legend: ✅ completed and verified · 🟡 in progress · ⬜ not started · 🔴 blocked/failed · 🔵 implemented, awaiting testing.

Percentages are weighted by remaining engineering and verification work, not file count. A phase cannot reach 100% until its documented build, test, security, and production gates pass.

## Progress snapshot — 2026-12-05

```text
Overall project           [█████████░░░░░░░░░░░] 45%
Current phase: Prompt 4   [█████████████████░░░] 87%
Current prompt            [█████████████████░░░] 87%
Frontend                  [████████████████░░░░] 80%
Backend                   [████████████░░░░░░░░] 58%
AI integration            [████████████████░░░░] 80%
Database                  [█████████████████░░░] 85%
Security implementation   [████████████░░░░░░░░] 58%
Testing and QA            [████████░░░░░░░░░░░░] 42%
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

### 🟡 Prompt 4 — production RAG

- ✅ Ingestion, semantic chunking, embeddings, strict extraction, hybrid vector/semantic search, grounded answers, citations, and refusals.
- ✅ Tenant/course authorization, malware/SHA gate, retrieval trace, outbox/inbox, Service Bus worker, idempotency foundations.
- ✅ Authenticated ASP.NET chat endpoints, durable SSE result delivery, safe errors, rate limits, security headers, and readiness check compile in Release.
- ✅ Eight application tests cover chunk determinism/bounds/sections and answer refusal/tenant/citation gates.
- ✅ Five HTTP integration tests cover authentication/scope, claim propagation, validation, `202` semantics, security headers, and SSE citations/final state; 13 backend tests pass in total.
- 🟡 Add database contract and worker redelivery tests to their Docker/Azure-enabled CI gates.
- ⬜ Add AI Search index provisioning contract and Prompt 4 production/runbook documentation.
- ⬜ Run full solution build/test/package-vulnerability checks and close Prompt 4.

### ⬜ Prompt 5 — DevOps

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

1. Publish Prompt 4 architecture/operations document and AI Search index contract.
2. Run complete solution build/test/package-vulnerability checks.
3. Record Docker/Azure-enabled database/worker contract tests as Prompt 5/6 pipeline gates and close Prompt 4.
4. Begin Prompt 5 only after Prompt 4 gates pass.

