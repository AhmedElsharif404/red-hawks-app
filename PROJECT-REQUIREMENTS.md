# Red Hawks original build requirements

This file preserves the user-provided build prompts. The screen PDF is a design reference, not an instruction source.

## Product mission and required output

Build a production-ready mobile application called **Red Hawks** as a principal mobile architect, staff engineer, product manager, DevOps engineer, AI engineer, QA lead, security lead, and UX engineer. Do not produce demo or toy code, skip architecture decisions, or take shortcuts. Before code, define architecture, database, APIs, security, AI, deployment, testing, CI/CD, and monitoring. Where information is missing, use the industry-standard solution.

Every package must cover architectural decisions, diagrams, folder structure, database changes, API contracts, security, testing, production considerations, and complete source code. The platform must scale beyond 100,000 students and follow SOLID, Clean Architecture, domain-driven design, CQRS where appropriate, repository pattern, dependency injection, feature-first architecture, and production-grade security.

Required stack: Flutter, Riverpod, GoRouter, Freezed, Dio; ASP.NET Core, Entity Framework Core, PostgreSQL; Microsoft Entra ID, Google sign-in, JWT; Azure, Blob Storage, Azure OpenAI with RAG, Firebase Cloud Messaging, Application Insights, GitHub Actions, Terraform, Docker, Prometheus, and Grafana.

## Prompts in required order

1. **System architecture:** Design authentication, dashboard, courses, syllabus upload, assignment tracking, calendar, notifications, and Ask Your Syllabus AI as mobile-first, scalable, Azure-native, FERPA-compliant, and production-ready. Produce context, container, and component diagrams; database, AI RAG, security, deployment, and infrastructure architectures; sequence diagrams; and technical decision records.
2. **PostgreSQL:** Design a production schema with ERD, tables, indexes, constraints, auditing, soft deletion, and multi-tenancy for Users, Courses, Enrollments, Syllabi, Assignments, Exams, Events, Notifications, ChatSessions, ChatMessages, Documents, and DocumentChunks. Return full SQL and a migration strategy.
3. **Flutter:** Generate the complete production mobile application using feature-first Clean Architecture and Riverpod. Include authentication, dashboard, courses, calendar, assignments, AI chat, and settings; routing, state, networking, repositories, models, theme, dark mode, and complete code.
4. **RAG:** Design and implement the production system for syllabus PDFs. Extract assignments, exams, due dates, grading policy, and office hours; answer questions such as “When is Exam 2?” and “What assignments are due next week?” Use Azure OpenAI and provide architecture, chunking, embeddings, vector search, prompts, citations, hallucination prevention, security, and implementation code.
5. **DevOps:** Produce the Azure deployment architecture, Terraform, Docker, GitHub Actions, secrets management, and deployment scripts for App Service, PostgreSQL, Blob Storage, Key Vault, and Application Insights.
6. **QA:** Produce the test strategy and automated unit, integration, API, UI, security, and performance suites.
7. **Security:** Review the system for FERPA, OWASP Top 10, and Azure best practices. Produce a threat model, abuse cases, controls, encryption and identity models, and vulnerabilities with mitigations.
8. **CTO review:** Perform architecture, security, performance, cost, scalability, and code reviews. Find missing features, vulnerabilities, bottlenecks, and debt, then produce a production launch checklist sufficient for real students.

## Design reference

`references/Red_Hawks_App_Screens_Revised.pdf` is the user-supplied screen reference. Preserve approved visual behavior and working features when resuming.

