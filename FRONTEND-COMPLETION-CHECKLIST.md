# Red Hawks frontend completion checklist

Audit date: 2026-12-05 (America/New_York)

Source of truth: all 19 visually rendered pages of `references/Red_Hawks_App_Screens_Revised.pdf`, plus the current Flutter route/widget/test inventory.

Status legend: ✅ complete and verified · 🟡 in progress · ⬜ not started · 🔴 blocked/failed · 🔵 implemented but incomplete or awaiting the required verification.

## Audit result

The PDF defines 73 distinct screen/state layouts (74 IDs if the Connect tab alias `4`, which opens `4.2`, is counted separately). The current app has 11 approximate route screens, all requiring some combination of design fidelity, navigation, state, localization, accessibility, or widget-test work. Therefore:

- ✅ Reference pages visually inspected: **19/19**.
- ✅ Required layouts inventoried: **73/73**.
- ✅ Current Flutter routes/widgets/tests inventoried.
- ✅ Baseline analyzer: no issues on Flutter 3.50.2 / Dart 3.14.2.
- ✅ Baseline unit tests: 10 passed, 0 failed.
- 🔵 Approximate layouts already present: **11/73**.
- ⬜ Fully design-matched and widget/navigation/screenshot verified layouts: **0/73**.
- ⬜ Missing or not separately implemented layouts: **62/73**.
- ⬜ Numbered final screenshots: **0/73**.

The earlier 80% figure represented feature-module scaffolding, not approved-design completion. Evidence-based frontend completion is **15%** at this checkpoint.

## Global implementation checklist

- 🔴 The approved origami LaGuardia Red Hawks logo source and redistribution provenance are absent. `assets/branding/README.md` records the exact institution-supplied asset/permission/variant requirements; `RedHawksBrand` now uses an accessible typographic fallback and does not extract the PDF raster.
- 🔵 PDF-derived crimson/light/dark colors, licensed Inter typography, radii, spacing, surfaces, 48-pixel controls, and component themes are implemented and focused-tested; full-screen light/dark goldens remain.
- 🔵 The approved `Home / Courses / Calendar / Connect / More` shell is implemented on `redhawks/flutter-review`, with translated labels, preserved back stacks, reselect-to-root, a rail at 840 px and wider, and 25 router tests. `/ask` and `/settings` remain routable. User-approved on 2026-12-05.
- 🔵 Entra/Google PKCE sign-in is implemented. Reference local email/password/account flows conflict with the approved centralized-identity security decision and must remain hosted by Entra; the app still needs approved welcome, language, cancellation, failure, and handoff UI.
- 🔵 Generated ARB catalogs now provide the same 315 English/Spanish/Arabic keys, app-wide generated delegates, English fallback, and persisted locale selection. Existing feature screens still need to replace their hard-coded English strings as Agents 2 and 3 implement them.
- 🔵 Arabic directionality and the reusable language selector pass RTL and 200% text-scale widget tests; full feature-layout and mirrored-navigation coverage remains.
- 🔵 System/light/dark persistence and token contrast are unit-tested; screen-level golden/accessibility coverage remains.
- 🔵 Generic loading/error/empty widgets exist. Offline detection, cached/stale state, success states, skeletons, and per-flow recovery are incomplete.
- 🔵 Responsive width constraints exist on sign-in only. Compact phone, large phone, tablet, split-screen, landscape, keyboard, and text-scale layouts are unverified.
- 🔵 Shared brand/button/language controls have meaningful semantics, 48-pixel targets, AA primary-action contrast, RTL, and 200% text-scale tests. Full-screen focus order, screen readers, reduced motion, and keyboard/switch access remain unverified.
- 🔴 Approved hawk motion/map animation and reduced-motion fallback are not implemented.
- 🔵 API repositories avoid fake runtime data. Preview-only fixtures live in `lib/preview/` and are launched only by `lib/main_preview.dart`; a test fails if `lib/main.dart` ever imports them.
- 🔵 Focused theme persistence, locale persistence/fallback, ARB parity, Arabic RTL, 200% text scale, brand semantics, and shared-control widget tests exist. Route/navigation, golden, feature-state, offline, and native integration suites remain.
- 🔵 Milestone screenshots are captured by PDF ID from the synthetic web preview: 0–0.7, tabs 1–5, Connect unavailable, and dark, Arabic RTL, Spanish and wide views. They are not committed. Other layouts are pending.

## 0 - Onboarding and account access (9 layouts)

| ID | Layout | Required controls and intended flow | Status / gap |
|---|---|---|---|
| 0 | Welcome | Language menu -> 0.7; Get started -> hosted account creation/sign-in choice; Sign in -> 0.1 | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |
| 0.1 | Sign in | College account -> Entra PKCE; Google -> Entra Google federation; forgot/recovery handled by identity provider; back -> 0 | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |
| 0.2 | Create account | Handoff to institution/Entra registration; preserve non-secret context on cancel/error; sign in -> 0.1 | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |
| 0.3 | Verify email | Continue after verification; resend -> hosted identity; change email -> hosted identity; safe polling/return | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |
| 0.3.1 | Verification resent | Back -> 0.3; Sign in -> 0.1; cooldown message | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |
| 0.4 | Change email | Hosted identity handoff; cancel -> 0.3; no local credential collection | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |
| 0.5 | Optional preferences | Study reminders; personalized tips; preferred language -> 0.7; Continue/Skip -> 1 | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |
| 0.6 | Reset password | Hosted identity recovery handoff; return -> 0.1; generic feedback | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |
| 0.7 | Choose language | English/Spanish/Arabic radio list; Apply in place; back to entry point; RTL | 🔵 Implemented on `redhawks/flutter-review` (Agent 2 screen, Agent 3 routing); widget and router tests pass and a PDF-ID screenshot is captured from the synthetic preview. User-approved on 2026-12-05; the live Entra flow is unverified. |

## 1 - Home, planning, sessions, and inbox (11 layouts)

| ID | Layout | Required controls and intended flow | Status / gap |
|---|---|---|---|
| 1 | Home | Bell -> 1.7; upcoming exam -> 2.4; assignment -> 2.4.1; My Week -> 1.1; Study Plan -> 1.2; Add syllabus -> 2.1 | 🔵 `/home` loads real API data and bell/calendar links, but approved masthead, week strip, planning actions, syllabus action, styling, and route coverage are incomplete. |
| 1.1 | My Week - This Week | Tabs -> 1.1b/1.1c; item details; complete/undo; assignment; lesson; study block; ask help; study session | ⬜ Missing. |
| 1.1a | My Week - Completed | Immediate success/undo; failed-save rollback; same item destinations | ⬜ Missing. |
| 1.1b | My Week - Next Week | Tabs; lesson/assignment destinations; add study block -> 1.3 | ⬜ Missing. |
| 1.1c | My Week - All | Group by week; item -> appropriate detail; preserve filter | ⬜ Missing. |
| 1.2 | Weekly Study Plan | Toggle proposed sessions; review times -> 3.3; custom block -> 1.3 | ⬜ Missing. |
| 1.3 | Add study block | Date/time/duration/goal; overlap warning; Save -> 1.4; cancel/back preserves safe draft | ⬜ Missing. Calendar has only a minimal personal-event dialog. |
| 1.4 | Study session | Goal/checklist; Mark complete -> 1.1a; Reschedule -> 1.3 | ⬜ Missing. |
| 1.5 | Ask for help | Tutoring -> 4.1; office hours -> 2.3.1; resources -> 2.6.2 | ⬜ Missing. |
| 1.6 | Lesson detail | Course/date/overview/practice; materials -> 2.6 | ⬜ Missing. |
| 1.7 | Notifications | Mark all read; item marks read and deep-links to exam/assignment/session | 🔵 `/notifications` now sits inside the shell so course deep links open with Back to the inbox; router tests cover the Home and More bells. Mark-all-read, approved grouping and style, and remaining states are missing. |

## 2 - Courses, syllabus, tasks, grades, materials, and AI (19 layouts)

| ID | Layout | Required controls and intended flow | Status / gap |
|---|---|---|---|
| 2 | Current courses | Current/Past tabs; term selector; course -> 2.2; Add syllabus -> 2.1 | 🔵 `/courses` loads real courses. Tabs, term picker, masthead/bell, approved cards, add action, and tests are missing. |
| 2.0a | Past courses | Current/Past tabs; term selector; read-only course -> 2.2 | ⬜ Missing. |
| 2.1 | Add a syllabus | File picker; course/section; remove/replace; Extract -> 2.1.1; validation/recovery | 🔵 Secure PDF upload exists, but course selector, approved layout, cancel/replacement paths, DOCX/text policy decision, and widget tests are incomplete. |
| 2.1.1 | Import status | Durable progress; cancel; retry/replace/manual recovery; Review -> 2.1.2 | 🔵 Progress is embedded in 2.1. Dedicated status/recovery layout and navigation are missing. |
| 2.1.2 | Review syllabus import | Course/instructor; fact groups; calendar toggle; edit -> 2.1.3; Confirm -> 2.2 | 🔵 `/syllabus-imports/:id/review` lists selectable facts and confirms them. Grouped layout, calendar toggle, edit/source flows, empty/conflict states, and tests are missing. |
| 2.1.3 | Edit extracted field sheet | Date/time/source; Save -> 2.1.2; Cancel -> 2.1.2 with draft policy | ⬜ Missing. |
| 2.2 | Course overview | Five tabs; exam -> 2.4; office -> 2.3.1; resources -> 2.6.2; tutoring -> 4.1; Ask -> 2.7 | 🔵 `/courses/:id` loads overview data, assignments/exams and three actions. Approved header, five tabs, exact destinations, and tests are missing. |
| 2.3 | Course tasks | Sort; complete/undo; task -> 2.4/2.4.1; Add -> 2.3.2 | 🔵 `/assignments` loads and toggles assignments. Course-tab layout, sort, task details, add task, undo/rollback UI, and tests are missing. |
| 2.3.1 | Professor and office hours | Source -> 2.6.1; email handoff; appointment -> 3.4 | ⬜ Missing. |
| 2.3.2 | Add/edit task | Required title; due date; priority; estimate; Save -> 2.3 | ⬜ Missing. |
| 2.4 | Exam detail | Review topics -> 1.6/2.6.2; Plan -> 1.3; View course -> 2.2 | ⬜ Missing. |
| 2.4.1 | Assignment detail | Materials -> 2.6; Add study time -> 1.3; Mark done -> 1.1a | ⬜ Missing. |
| 2.4.2 | Course schedule | Exam/assignment details; Review dates -> 3.3 | ⬜ Missing. |
| 2.5 | Grades | Valid-weight estimate; editable grade entries; Save; breakdown -> 2.5.1 | ⬜ Missing. |
| 2.5.1 | Grading breakdown | Category weights/validation; source -> 2.6.1 | ⬜ Missing. |
| 2.6 | Course materials | Syllabus -> 2.6.1; textbook/resources -> 2.6.2; Ask -> 2.7 | ⬜ Missing. |
| 2.6.1 | Syllabus viewer | Page navigation; cited highlight; original file; Ask -> 2.7 | ⬜ Missing. Secure authorized download/view contract still depends on backend. |
| 2.6.2 | Study resources | Textbook/notes/topic links; failed-link isolation; tutoring -> 4.1 | ⬜ Missing. Backend resource directory is not implemented. |
| 2.7 | Ask Your Syllabus | Course selection; durable chat; suggestions; send/cancel; citation -> 2.6.1; refusal/offline/reconnect states | 🔵 `/ask` implements real API/SSE chat, grounding states, and citations. Approved course-specific layout, citation viewer route, empty/offline/reconnect/accessibility states, and widget/navigation tests are incomplete. |

## 3 - Calendar and date overrides (7 layouts)

| ID | Layout | Required controls and intended flow | Status / gap |
|---|---|---|---|
| 3 | Calendar agenda | Week navigation; remembered Agenda/Week toggle; event details; Add -> 3.1; appointment -> 3.4 | 🔵 `/calendar` loads real events by month and can add a date-only event. Approved week agenda, toggle, detail routes, appointment, and tests are missing. |
| 3.0a | Calendar week grid | Seven-day/time grid; untimed row; Agenda; event details; Add; appointment; change date | ⬜ Missing. |
| 3.1 | Add/edit event | Title/type/date/start/end; switch to 1.3/3.4; Save -> 3.2 | 🔵 Minimal add-personal-event dialog exists; full page/edit/type/time/validation flows are missing. |
| 3.2 | Calendar event detail | Edit -> 3.1; imported override -> 3.5; back -> 3 | ⬜ Missing. |
| 3.3 | Review calendar additions | Per-item selection/conflict/duplicate; set time -> 1.3; batch add -> 3; cancel -> 1.2 | ⬜ Missing. |
| 3.4 | Professor appointment | Date/time/reason; save -> 3; office hours -> 2.3.1; booking-link handoff | ⬜ Missing. |
| 3.5 | Change test date | Preserve original; updated date/time/reason; Save -> 3; source -> 2.6.1 | ⬜ Missing. |

## 4 - Connect / Study Buddy and campus services (9 layouts)

`4` is the Connect tab entry and opens `4.2`; it is not counted as an additional distinct layout.

| ID | Layout | Required controls and intended flow | Status / gap |
|---|---|---|---|
| 4.2 | Study Buddy hawks | Consent-aware GPA/course data; animated hawks; select -> 4.2.1; list -> 4.2a; invitations -> 4.2.2 | 🔵 The Connect tab (4 → 4.2) shows an honest unavailable state with a privacy note and a link to campus support until the Study Buddy APIs exist. The hawks, match, invitation and connection layouts are missing. |
| 4.2.1 | Study Buddy match sheet | Limited pre-consent fields; Send -> 4.2.2; Hide -> 4.2; duplicate prevention | ⬜ Missing. |
| 4.2.2 | Invitations | Received/Sent; accept -> 4.2.3; decline; expired/pending; return -> 4.2 | ⬜ Missing. |
| 4.2.3 | Connected classmate | Mutual-consent fields only; profile; remove -> 4.2.2 | ⬜ Missing. |
| 4.2a | Study Buddy list | Course filter; Hawks/List; match -> 4.2.1; invitations -> 4.2.2 | ⬜ Missing; required accessible alternative to animation. |
| 4.1 | Tutoring | Course and mode filters; provider -> 4.1.1; campus directory -> 4.3 | ⬜ Missing. The More row opens an unavailable screen (`/more/tutoring`). |
| 4.1.1 | Tutoring details | About/details; verified external booking/contact; back -> 4.1 | ⬜ Missing. |
| 4.3 | Campus resources | Search/categories/official quick links; service -> 4.3.1; tutoring -> 4.1 | ⬜ Missing. The Connect action and More row open an unavailable screen (`/more/campus-resources`). |
| 4.3.1 | Campus resource detail | Purpose/location/hours; verified external page; back -> 4.3 | ⬜ Missing. |

## 5 - More, profile, progress, settings, privacy, and help (18 layouts)

| ID | Layout | Required controls and intended flow | Status / gap |
|---|---|---|---|
| 5 | More | Profile -> 5.1; progress -> 5.2; resources/tutoring/support; settings 5.3-5.7; Sign out -> 5.7 | 🔵 More hub implemented with bell and unread badge, profile, progress, featured campus resources, tutoring, campus support, settings rows, help and sign-out; router-tested and screenshot captured. Profile, accessibility, notification settings and privacy rows open the combined `/settings` until 5.1/5.3/5.4/5.5 exist. |
| 5.1 | Profile and language | Photo -> 5.1.2; username edit; email -> hosted identity; language -> 0.7; password -> hosted identity; save; privacy -> 5.5 | ⬜ Missing dedicated screen. Session summary exists inside settings. |
| 5.1.1 | Change password | Hosted identity handoff/status; recovery -> 0.6; back -> 5.1 | ⬜ Reference local password form is superseded by Entra; safe handoff screen missing. |
| 5.1.2 | Profile photo sheet | Choose/preview/remove/default; cancel -> 5.1; upload failure preserves avatar | ⬜ Missing; Blob/avatar backend contract not implemented. |
| 5.2 | Progress | Level/XP, streak/tasks/study, course progress; degree -> 5.2.1; goals -> 5.2.3 | ⬜ Missing; the progress backend is not implemented. The More row opens an unavailable screen (`/more/progress`). |
| 5.2.1 | Degree map details | Credits/groups; document; upload/replace -> 5.2.2 | ⬜ Missing; degree-audit backend is not implemented. |
| 5.2.2 | Review degree map | File/credits/requirements; Confirm -> 5.2.1; choose file | ⬜ Missing. |
| 5.2.3 | Term goals | Complete/add goals; validation and optimistic rollback | ⬜ Missing. |
| 5.3 | Accessibility | Text scale; dark mode; persistent live application; accessible labels | 🔵 Theme mode exists elsewhere. Dedicated text-size control, persistence, screen, and semantics tests are missing. |
| 5.4 | Notification settings | Push/email/study toggles; Teams -> 5.4.1; inbox -> 1.7 | 🔵 Push toggle exists in settings. Email/reminder separation, Teams, approved screen, permissions/error states, and tests are missing. |
| 5.4.1 | Link Microsoft Teams | Data-sharing explanation; Continue external OAuth; Cancel -> 5.4 | ⬜ Missing; Teams integration backend is not implemented. |
| 5.5 | Privacy and data | Analytics; discoverability; public profile; delete schedule -> 5.5.1; delete account -> 5.5.2 | 🔵 Analytics/discoverability toggles and an account-deletion request exist. Approved screen, public profile, schedule deletion, and destructive flows are incomplete. |
| 5.5.1 | Delete schedule dialog | Explain scope; Cancel -> 5.5; Delete -> 5.5; pending/success/error | ⬜ Missing. |
| 5.5.2 | Delete account dialog | Reauthentication through Entra; Cancel -> 5.5; irreversible workflow; success -> 0 | 🔵 A generic request dialog exists, but it does not match approved reauthentication/lifecycle flow. Backend privacy workflow is incomplete. |
| 5.6 | Help and support | Search; article -> 5.6.2; report -> 5.6.1; campus -> 4.3; tutoring -> 4.1 | ⬜ Missing. The More row opens an unavailable screen (`/more/help`). |
| 5.6.1 | Report a problem | Topic/message/reply; preserve draft on failure; Submit -> 5.6; Cancel -> 5.6 | ⬜ Missing; support backend is not implemented. |
| 5.6.2 | Help article | Content; deep link to feature; report -> 5.6.1 | ⬜ Missing. |
| 5.7 | Sign out confirmation | Cancel -> 5; revoke/clear secure session; Sign out -> 0.1 | 🔵 Confirmation dialog implemented. Router tests cover Cancel (stays signed in) and Sign out (clears the session, lands on 0.1 with a safe return, private routes protected). Live token revocation is unverified. |

## Required state matrix for every applicable screen

Each implemented data screen must have deterministic tests and screenshots for applicable states:

| State | Required behavior | Current coverage |
|---|---|---|
| Loading | Layout-stable skeleton or meaningful progress; cancel when operation is long | 🔵 Generic spinner; upload has progress. |
| Empty | Explain why empty and provide the primary safe next action | 🔵 Some lists have empty states. |
| Offline | Show cached/stale status, queued-safe action policy, reconnect/retry; never imply server save | ⬜ Missing. |
| Recoverable error | Plain safe message, retry, preserved input/draft | 🔵 Generic error; form draft policies incomplete. |
| Authorization/session expired | Reauthenticate through Entra, preserve non-secret route intent | ⬜ Missing UI/test. |
| Validation | Inline field-specific message, focus first error, screen-reader announcement | ⬜ Incomplete. |
| Success | Confirm exact saved outcome; undo where specified; avoid false success before server commit | ⬜ Incomplete. |
| Conflict | Display changed server data and offer refresh/reapply where safe | ⬜ Missing. |
| Destructive pending/completed | Explicit scope, reauth where required, durable status and audit-safe messaging | ⬜ Incomplete. |
| AI refusal/conflict | Clearly separate insufficient/conflicting evidence from a grounded answer | 🔵 Controller/model support exists; screen-level tests missing. |

## Navigation flows requiring automated coverage

- ⬜ Welcome -> hosted sign-in/registration -> optional preferences -> Home.
- ⬜ Bottom navigation state preservation across Home, Courses, Calendar, Connect, More.
- ⬜ Home -> notification/deadline/planning/session/help deep links and back-stack restoration.
- ⬜ Course -> five tabs -> task/exam/material/source/citation routes.
- ⬜ Syllabus select -> durable progress -> review/edit/source -> confirm -> course/calendar.
- ⬜ Calendar agenda/week -> add/edit/detail -> imported-date override -> source.
- ⬜ Study Buddy hawks/list -> consent-aware match -> invitations -> connected/remove.
- ⬜ More -> profile/progress/accessibility/notification/privacy/help and external handoffs.
- ⬜ Sign-out and destructive confirmations, including cancel and failure paths.
- ⬜ Notification/deep-link cold start, warm start, missing-access, and expired-resource behavior.
- ⬜ AI question -> persisted SSE answer -> citation -> exact syllabus page -> return to chat.

## Test and screenshot exit criteria

- ✅ Baseline `flutter analyze --fatal-infos --fatal-warnings`: no issues.
- ✅ Baseline `flutter test`: 10 passed.
- ✅ Flutter foundation analyzer: no issues; 20/20 tests passed on Flutter 3.50.2 / Dart 3.14.2.
- ✅ `dart format --output=none --set-exit-if-changed lib test integration_test` for the Flutter foundation.
- ⬜ Widget tests for every layout and all applicable state variants.
- ⬜ Router tests for every navigation edge listed above.
- ⬜ Accessibility tests for semantics, text scale, focus order, tap targets, contrast, RTL, and reduced motion.
- ⬜ Golden tests in light/dark English plus representative Spanish and Arabic/RTL screens at phone/tablet sizes.
- ⬜ Real Android integration run; iOS run on macOS/Xcode; identity/Firebase test environments.
- ⬜ Screenshots named by reference ID under a deterministic review artifact directory; no fake data in production builds.
- ⬜ User visual and functional approval before Prompt 5 resumes.

## Backend-dependent versus frontend-completable

Frontend work can complete layouts, validation, navigation, accessibility, preview fixtures, and API-bound state machines without pretending the server is available. Live functionality still depends on unfinished APIs for Study Buddy, campus/tutoring directories, full planning/study sessions, grades, course materials/viewer downloads, progress/degree map/goals, Teams, help/support, profile photos, and privacy deletion lifecycle. These must render honest unavailable/error/empty states until their production contracts exist; they must not use fake runtime data.

Existing backend-connected paths are authentication, dashboard, courses, assignments, calendar list/create, notifications, settings preferences/account-deletion request, syllabus upload/review, and Ask Your Syllabus chat. Their frontend implementation still requires the fidelity and verification work identified above.
