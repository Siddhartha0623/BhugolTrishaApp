# PHASE 1 — Implementation Roadmap (10 Phases)

**Project:** Bhugol Trisha — Premium Educational Android Application

---

## Overview

| Phase | Focus | Deliverable | Exit Criteria |
|-------|-------|-------------|---------------|
| 1 | Architecture, Firebase setup, planning | Docs, Firebase project, security rules | Environment verified; Firebase project provisioned; rules defined |
| 2 | Flutter project + home screen | Flutter app skeleton, premium home screen | Home screen renders with branding, notice board, quick access, bottom nav |
| 3 | Authentication & profiles | Login, register, Google sign-in, student profile | Auth works; profile persisted; guest vs registered configurable |
| 4 | Courses & study materials | Course browsing, PDF viewing, bookmarks | Content hierarchy renders; PDF opens; search/filter works |
| 5 | MCQ examination system | Test timer, auto-submit, results, leaderboard | Test flows end-to-end; results validated server-side |
| 6 | Notices & notifications | Notice board, FCM, in-app history | Notices publish; push received; history lists |
| 7 | Admin web dashboard | Next.js dashboard, role-based | All admin CRUD working; students cannot access admin routes |
| 8 | Security rules & backend validation | Firestore/Storage rules, Cloud Functions | Rules deployed; functions tested; no client-trusted scoring |
| 9 | Testing & bug fixing | Unit/widget/integration tests, crash reporting | Tests pass; no critical bugs; Crashlytics integrated |
| 10 | Release-ready Android build | APK/AAB, Play Store prep | Signed build; obfuscation; store assets ready |

---

## Phase-by-Phase Task Breakdown

### PHASE 1 — Architecture, Firebase Setup & UI/UX Planning (Current)

**Tasks:**
1. [x] Inspect development environment (Flutter 3.41.4, Dart 3.11.1, Android SDK, Node 24, JDK 21)
2. [x] Create project architecture document
3. [x] Define Firestore data model
4. [x] Define Firebase security rules
5. [x] Define Firebase configuration requirements
6. [x] Create 10-phase implementation roadmap
7. [ ] Provision Firebase project `bhugol-trisha`
8. [ ] Register Android app + download `google-services.json`
9. [ ] Enable Auth providers (Email/Password, Google)
10. [ ] Create Firestore (Native mode) + Storage bucket
11. [ ] Upload institute assets (logo, teacher photo, banners)
12. [ ] Enable App Check, Crashlytics, Performance Monitoring

**Exit criteria:** Environment ready, Firebase project provisioned, architecture documented.

---

### PHASE 2 — Flutter Project Setup & Complete Home Screen

**Tasks:**
1. [ ] `flutter create mobile_app` (org `com.bhugoltrisha`, package `com.bhugoltrisha.app`)
2. [ ] Configure `firebase_core`, `firebase_options.dart`
3. [ ] Set up Riverpod provider structure
4. [ ] Implement Material Design 3 theme (light/dark, Noto Sans Bengali + Noto Sans fonts)
5. [ ] Set up localization (ARB files: `en`, `bn`)
6. [ ] Build home screen:
   - Top header: logo, institute name, teacher photo, notification icon, profile icon
   - Welcome section: welcome message, teacher intro, educational banner
   - Notice board: announcements, exam notices, admission notices, updates
   - Quick access: 8 tiles (courses, materials, suggestions, PYQs, model sets, MCQ tests, online classes, links)
   - Popular courses: class/subject cards
   - Bottom navigation: Home, Courses, Tests, Notifications, Profile
7. [ ] Add loading indicators, error handling
8. [ ] Test on Pixel_10a emulator

**Exit criteria:** Home screen fully functional, branded, bilingual, responsive.

---

### PHASE 3 — Authentication & Student Profiles

**Tasks:**
1. [ ] Implement Auth repository (Firebase Auth)
2. [ ] Login screen (email/password), registration screen
3. [ ] Google Sign-In integration
4. [ ] Phone auth (optional, behind feature flag)
5. [ ] Student profile creation/update (name, photo, class, academic level, subjects, language)
6. [ ] Guest vs registered access policy (configurable from `institute_settings`)
7. [ ] Profile screen + edit profile
8. [ ] Logout + account deletion request
9. [ ] Persist session & language in `shared_preferences`
10. [ ] Form validation for all auth forms
11. [ ] Unit tests for auth flows

**Exit criteria:** Students can register/login, manage profiles; guests can browse public content; access policy configurable.

---

### PHASE 4 — Course & Study Material Systems

**Tasks:**
1. [ ] Course browser: class-wise, subject-wise categories
2. [ ] Chapter → topic → lesson navigation
3. [ ] Lesson types: PDF notes, images/diagrams, video, text summaries
4. [ ] PDF viewing inside app (`pdfx` or Syncfusion)
5. [ ] Download option (where permitted)
6. [ ] Search across courses/materials
7. [ ] Filter by class/subject/category
8. [ ] Study materials section: class notes, subject notes, important questions, PYQs, model papers, suggestions
9. [ ] Bookmark materials (registered users only)
10. [ ] Recently viewed materials (local cache)
11. [ ] Pagination for large datasets
12. [ ] Offline caching (Firestore persistence + file cache)
13. [ ] Widget tests for course/material screens

**Exit criteria:** Full content hierarchy browsable; PDFs viewable/downloadable; search/filter/bookmark working.

---

### PHASE 5 — MCQ Examination System

**Tasks:**
1. [ ] Examination browser: chapter/subject/class/full syllabus/competitive tests
2. [ ] Test taking UI: MCQ options, countdown timer, question navigation
3. [ ] Auto-submit on time expiry
4. [ ] Client submits answers; Cloud Function recomputes score securely
5. [ ] Result screen: score, percentage, correct/wrong analysis, explanations
6. [ ] Test history & performance tracking
7. [ ] Leaderboard (with privacy controls — optional display name)
8. [ ] Free MCQ tests
9. [ ] Unit + integration tests for test flow
10. [ ] Security: Functions validates scoring; rules prevent client writing `exam_results`

**Exit criteria:** Tests can be taken and submitted; results calculated securely; leaderboard displays.

---

### PHASE 6 — Notice Board & Notification System

**Tasks:**
1. [ ] Notice board screen: announcements, exam notices, admission notices, updates
2. [ ] Notice detail view
3. [ ] FCM integration (foreground/background handlers)
4. [ ] Push notifications for: new materials, PDF uploads, exam notices, upcoming exams, new MCQ tests, announcements, new courses
5. [ ] In-app notification history screen
6. [ ] Mark as read
7. [ ] Admin sends notices + push via dashboard
8. [ ] Localization of all notification content

**Exit criteria:** Notices display; push notifications received; in-app history available.

---

### PHASE 7 — Admin Web Dashboard (Next.js)

**Tasks:**
1. [ ] Next.js 15 App Router + Tailwind + shadcn/ui
2. [ ] Firebase Admin SDK (server-only, never exposed to client)
3. [ ] Role-based auth: Super Admin, Content Manager, Teacher
4. [ ] Dashboard: total students, active students, courses, materials, exams, recent activity
5. [ ] Course management: CRUD courses, chapters, lessons, uploads
6. [ ] Study material management: upload PDFs/images, organize by class/subject, publish/unpublish
7. [ ] Examination management: create MCQ tests, add questions/options, set duration/marks, publish, view results
8. [ ] Notice management: publish/edit/delete, send push notifications
9. [ ] Student management: view profiles, manage access, handle deletion requests
10. [ ] Institute settings: logo, teacher photo, info, banners, contact, app config
11. [ ] Route guards: students cannot access admin routes

**Exit criteria:** Full admin dashboard functional, role-secured, responsive.

---

### PHASE 8 — Firebase Security Rules & Backend Validation

**Tasks:**
1. [ ] Deploy `firestore.rules`
2. [ ] Deploy `storage.rules`
3. [ ] Deploy Cloud Functions (exam result validation, push notifications, settings)
4. [ ] Enable App Check enforcement (production)
5. [ ] Verify no Admin SDK in Flutter app
6. [ ] Security review: role escalation, IDOR, client-trusted scoring
7. [ ] Create composite Firestore indexes

**Exit criteria:** Rules deployed and tested; functions validated; security review passed.

---

### PHASE 9 — Complete Testing & Bug Fixing

**Tasks:**
1. [ ] Unit tests (auth, repositories, validators)
2. [ ] Widget tests (screens, form validation)
3. [ ] Integration tests (login → course → test → result flow)
4. [ ] Device testing on Pixel_10a emulator + physical device if available
5. [ ] Bilingual rendering test (Bengali Unicode, Noto Sans Bengali)
6. [ ] Light/dark theme test
7. [ ] Low-end device performance test (startup time, memory)
8. [ ] Offline mode test
9. [ ] Crashlytics smoke test
10. [ ] Fix all critical/high bugs

**Exit criteria:** All tests pass; no critical bugs; bilingual verified.

---

### PHASE 10 — Release-Ready Android Build & Play Store Preparation

**Tasks:**
1. [ ] Configure app signing (release keystore)
2. [ ] Generate SHA-1/SHA-256 for release; update Firebase Google Sign-In
3. [ ] Enable code shrinking (R8/ProGuard) for release
4. [ ] Build app bundle (`.aab`) for Google Play
5. [ ] App icon, splash screen, feature graphics
6. [ ] Privacy policy, terms of service
7. [ ] Store listing (English + Bengali)
8. [ ] Release notes
9. [ ] Final `flutter doctor` + `flutter build appbundle` verification
10. [ ] Task report: completed / pending / failed

**Exit criteria:** Signed `.aab` built; store assets ready; task report complete.

---

## Task Tracking Report

Maintained in `docs/phase1/task_report.md`. Status categories:

| Status | Meaning |
|--------|---------|
| Not Started | Planned, not begun |
| In Progress | Currently being worked on |
| Completed | Implemented and tested |
| Blocked | Waiting on dependency/decision |
| Failed | Attempted, did not meet exit criteria |

The task report is updated at the end of every development session per Development Rule #15.

---
