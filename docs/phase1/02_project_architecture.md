# PHASE 1 — Project Architecture

**Project:** Bhugol Trisha — Premium Educational Android Application  
**Institute:** Bhugol Trisha  
**Teacher / Founder:** Ashim Panja

---

## 1. High-Level Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         CLIENT LAYER                             │
│  ┌──────────────┐  ┌──────────────┐  ┌─────────────────────┐   │
│  │ Flutter App  │  │  Next.js Web │  │  Admin Dashboard    │   │
│  │ (Android)    │  │  (Responsive │  │  (Role-based)       │   │
│  └──────────────┘  │   Dashboard) │                       │   │
│        │           └──────────────┘ └─────────────────────┘   │
│        └───────────────┬───────────────────────────────┘   │
│                        │ HTTPS / REST + Firebase SDKs         │
└────────────────────────┼───────────────────────────────────────┘
                         │
┌────────────────────────┼───────────────────────────────────────┐
│                      FIREBASE PLATFORM                          │
│  ┌─────────────┐ ┌─────────────┐ ┌──────────────────────┐     │
│  │  Auth       │ │  Firestore  │ │   Cloud Storage      │     │
│  │  (Email,    │ │  (NoSQL DB) │ │   (PDF, video, img)  │     │
│  │   Google,   │ │             │ │   + metadata refs    │     │
│  │   Phone)    │ └─────────────┘ └──────────────────────┘     │
│  └─────────────┘                                              │
│  ┌─────────────┐ ┌─────────────┐ ┌──────────────────────┐     │
│  │  FCM        │ │  App Check  │ │   Cloud Functions    │     │
│  │  (Push)     │ │  (Abuse     │ │   (Secure validation)│     │
│  └─────────────┘ │   protection│ │   + admin ops)       │     │
│                 └─────────────┘ └──────────────────────┘     │
└─────────────────────────────────────────────────────────────────┘
```

---

## 2. Repository Structure (Monorepo)

```
D:\BhugolTrishaApp\
├── mobile_app/                 # Flutter Android application
│   ├── android/                # Android native config
│   ├── assets/
│   │   ├── fonts/              # Noto Sans Bengali + Noto Sans
│   │   ├── images/             # Logo, teacher photo, banners
│   │   └── icons/              # App icons
│   ├── lib/
│   │   ├── main.dart
│   │   ├── core/               # Theme, constants, utils, DI
│   │   │   ├── theme/
│   │   │   ├── services/       # Firebase, storage, messaging
│   │   │   ├── network/        # API clients, exceptions
│   │   │   └── utils/          # l10n, formatting, validators
│   │   ├── features/
│   │   │   ├── auth/           # Login, register, profile
│   │   │   ├── home/           # Home screen widgets
│   │   │   ├── courses/        # Course browsing
│   │   │   ├── study_materials/# Notes, PDFs, bookmarks
│   │   │   ├── examinations/   # MCQ tests, leaderboard
│   │   │   ├── notices/        # Notice board
│   │   │   ├── notifications/  # In-app notification history
│   │   │   └── profile/        # Student dashboard
│   │   ├── l10n/               # ARB localization (en, bn)
│   │   ├── routes/
│   │   └── shared/             # Reusable widgets
│   ├── test/                   # Unit & widget tests
│   ├── pubspec.yaml
│   └── firebase_options.dart
├── admin_panel/                # Next.js web dashboard
│   ├── app/                    # App router (Next.js 14+)
│   ├── components/
│   ├── lib/                    # Firebase Admin (server-only)
│   ├── public/
│   ├── package.json
│   └── next.config.js
├── firebase/
│   ├── firestore.rules
│   ├── storage.rules
│   └── functions/              # Cloud Functions (TypeScript)
├── docs/                       # Architecture & planning docs
├── .gitignore
└── README.md
```

---

## 3. Technology Stack & Package Versions

All packages: latest mutually compatible stable versions at time of development.

### Mobile (Flutter/Dart 3.11.1)
| Purpose | Package (stable) |
|---|---|
| State management | `flutter_riverpod: ^2.6.1` |
| Firebase core | `firebase_core: ^3.12.0` |
| Firebase Auth | `firebase_auth: ^5.5.0` |
| Cloud Firestore | `cloud_firestore: ^5.6.0` |
| Firebase Storage | `firebase_storage: ^12.4.0` |
| Firebase Messaging | `firebase_messaging: ^15.2.0` |
| Firebase App Check | `firebase_app_check: ^0.4.0` |
| Localization | `flutter_localizations` (SDK) + `intl: ^0.19.0` |
| PDF view | `syncfusion_flutter_pdfviewer: ^26.2.9` or `pdfx: ^2.5.0` |
| Image loading | `cached_network_image: ^3.4.0` |
| HTTP client | `dio: ^5.7.0` |
| Routing | `go_router: ^14.2.0` |
| Local storage | `shared_preferences: ^2.3.0`, `hive: ^2.2.3` |
| Connectivity | `connectivity_plus: ^6.1.0` |
| Shimmer/loading | `shimmer: ^3.0.0` |
| Animations | `animate_do: ^3.3.0` |
| Date/Time | `intl` |
| Validators | `flutter_form_builder: ^9.0.0` |
| Logging | `logger: ^2.4.0` |
| Crash reporting | Firebase Crashlytics (`firebase_crashlytics: ^4.2.0`) |

### Web Admin (Next.js)
| Purpose | Package |
|---|---|
| Framework | `next: ^15.x` (App Router) |
| Language | TypeScript |
| Styling | Tailwind CSS + shadcn/ui |
| Firebase Admin SDK | `firebase-admin: ^13.x` |
| Client Firebase SDK | `firebase: ^11.x` |
| State | React Hook Form + Zod |
| Charts | Recharts |
| Data table | TanStack Table |

---

## 4. Cloud Firestore Data Model

Collections are organized by educational hierarchy: **level → class → subject → chapter → topic → lesson/material**.

### `users` (student profiles)
```
documentId: <auth_uid>
{
  fullName: string,
  email: string?,
  phone: string?,
  photoURL: string?,
  academicLevel: "class_5_8" | "class_9_10" | "class_11_12" | "college" | "competitive",
  class: string?,
  selectedSubjects: array<string>,   // ["geography", "bengali", "history"]
  language: "en" | "bn",
  role: "student",
  isGuest: bool,                     // false for registered
  createdAt: timestamp,
  updatedAt: timestamp,
  lastLoginAt: timestamp?,
  isActive: bool,
  accountDeletionRequestedAt: timestamp?,
}
```

### `institute_settings` (singleton doc `settings`)
```
{
  instituteName: "Bhugol Trisha",
  teacherName: "Ashim Panja",
  teacherPhotoURL: string?,
  teacherQualifications: string,
  teacherExperience: string,
  teacherIntroduction: string,
  instituteLogoURL: string?,
  contactEmail: string?,
  contactPhone: string?,
  address: string?,
  bannerURLs: array<string>,
  appConfig: {
    allowGuestBrowsing: bool,
    requireAuthForTests: bool,
    requireAuthForBookmarks: bool,
    defaultLanguage: "en" | "bn",
  },
  updatedAt: timestamp,
  updatedBy: string?  // admin uid
}
```

### `banners`
```
{
  title: string,
  subtitle: string?,
  imageURL: string,
  linkType: "course" | "notice" | "external" | "none",
  linkTarget: string?,
  isActive: bool,
  order: number,
  createdAt: timestamp,
}
```

### `classes`
```
{
  name: string,                  // "Class 5", "Class 10", etc.
  academicLevel: string,         // references level
  order: number,
  isActive: bool,
  createdAt: timestamp,
}
```

### `subjects`
```
{
  name: string,                  // "Geography", "Bengali", "History"
  code: string,                  // "geo", "ben", "hist"
  description: string?,
  icon: string?,
  isActive: bool,
  order: number,
  createdAt: timestamp,
}
```

### `courses`
```
{
  title: string,
  description: string?,
  classId: string,               // ref classes
  subjectId: string,             // ref subjects
  academicLevel: string,
  coverImageURL: string?,
  isPublished: bool,
  totalChapters: number,
  createdAt: timestamp,
  updatedAt: timestamp,
}
```

### `chapters`
```
{
  courseId: string,
  title: string,
  chapterNumber: number,
  summary: string?,
  order: number,
  isPublished: bool,
  createdAt: timestamp,
}
```

### `lessons`
```
{
  chapterId: string,
  title: string,
  type: "pdf" | "video" | "image" | "text",
  contentURL: string?,           // Storage ref
  description: string?,
  durationMinutes: number?,
  order: number,
  isPublished: bool,
  createdAt: timestamp,
}
```

### `study_materials`
```
{
  title: string,
  description: string?,
  category: "class_notes" | "geography_notes" | "bengali_notes" | "history_notes" |
            "important_questions" | "previous_year_papers" | "model_papers" | "suggestions",
  classId: string?,
  subjectId: string?,
  fileType: "pdf" | "image",
  fileURL: string?,              // Storage ref
  thumbnailURL: string?,
  isDownloadable: bool,
  isPublished: bool,
  viewCount: number,
  downloadCount: number,
  createdAt: timestamp,
  updatedAt: timestamp,
}
```

### `examinations`
```
{
  title: string,
  description: string?,
  classId: string?,
  subjectId: string?,
  chapterId: string?,
  type: "chapter" | "subject" | "class" | "full_syllabus" | "competitive",
  totalQuestions: number,
  durationMinutes: number,
  totalMarks: number,
  passingMarks: number?,
  isPublished: bool,
  isFree: bool,
  createdAt: timestamp,
  updatedAt: timestamp,
  createdBy: string,             // admin uid
}
```

### `questions`
```
{
  examinationId: string,
  questionText: string,
  options: array<string>,        // 4 options
  correctOptionIndex: number,
  explanation: string?,
  marks: number,
  order: number,
  createdAt: timestamp,
}
```

### `exam_attempts`
```
{
  studentId: string,             // ref users
  examinationId: string,
  answers: map<string, number>,  // questionId -> selectedOptionIndex
  timeTakenSeconds: number,
  startedAt: timestamp,
  submittedAt: timestamp?,
  isAutoSubmitted: bool,
  status: "in_progress" | "completed" | "expired",
  createdAt: timestamp,
}
```

### `exam_results`
```
{
  attemptId: string,             // ref exam_attempts
  studentId: string,
  examinationId: string,
  score: number,
  totalMarks: number,
  percentage: number,
  correctAnswers: number,
  wrongAnswers: number,
  passed: bool,
  rank: number?,
  createdAt: timestamp,
}
```

### `notices`
```
{
  title: string,
  content: string,
  type: "announcement" | "examination" | "admission" | "update",
  targetAudience: "all" | "class_5_8" | "class_9_10" | "class_11_12" | "college" | "competitive",
  isPublished: bool,
  publishDate: timestamp,
  expiryDate: timestamp?,
  createdBy: string,
  createdAt: timestamp,
  updatedAt: timestamp?,
}
```

### `notifications` (in-app history)
```
{
  recipientId: string?,          // null = all users
  title: string,
  body: string,
  type: "material" | "exam" | "notice" | "test" | "announcement",
  data: map<string, string>?,    // FCM payload
  isRead: bool,
  createdAt: timestamp,
}
```

### `bookmarks`
```
{
  studentId: string,
  materialId: string?,           // ref study_materials
  chapterId: string?,            // ref chapters
  createdAt: timestamp,
}
```

### `admin_users`
```
documentId: <auth_uid>
{
  fullName: string,
  email: string,
  role: "super_admin" | "content_manager" | "teacher",
  isActive: bool,
  createdAt: timestamp,
  updatedAt: timestamp,
}
```

---

## 5. Security Rules Overview

- **Firestore**: role-based read/write on `users`, `admin_users`; public read for published content (`courses`, `chapters`, `lessons`, `study_materials`, `notices`, `banners`, `institute_settings`); authenticated write only for own user doc; admin-only writes for content collections.
- **Storage**: public read for published files under `published/`; authenticated write for own profile; admin-only write for content uploads under `content/`.
- **App Check**: enforced on Firestore and Storage in production.
- **Client**: never embeds Admin SDK or service account keys.

See `docs/phase1/04_firebase_security_rules.md` for full rules.

---

## 6. Authentication & Access Policy

| Feature | Guest | Registered Student | Admin |
|---|---|---|---|
| Public institute info, banners | ✅ | ✅ | ✅ |
| Browse published courses/materials | ✅ (configurable) | ✅ | ✅ |
| View PDFs (published) | ✅ (configurable) | ✅ | ✅ |
| Take tests / test history | ❌ | ✅ | ✅ (view) |
| Bookmark materials | ❌ (configurable) | ✅ | ✅ |
| Notifications / history | ❌ | ✅ | ✅ |
| Profile & dashboard | ❌ | ✅ | ✅ |
| Admin operations | ❌ | ❌ | ✅ (role-scoped) |

Login options: Email/Password, Google Sign-In, Phone (optional). Configurable via `institute_settings.appConfig`.

---

## 7. Localization (i18n)

- Locales: `en` (English), `bn` (Bengali).
- Font: Noto Sans Bengali + Noto Sans (regular, medium, bold).
- Language selection at first launch; persisted in `shared_preferences`; switchable from Settings.
- All UI strings externalized in ARB files (`l10n/en.arb`, `l10n/bn.arb`).
- RTL not required (Bengali is LTR), but Bengali Unicode shaping and font fallback handled.

---

## 8. Offline & Performance Strategy

- Firestore persistence enabled; frequently accessed content cached locally.
- PDF/images cached via `cached_network_image` + `pdfx` local file cache.
- Pagination on lists (courses, materials, notices, notifications, leaderboard).
- Lazy loading with Riverpod providers (AsyncValue).
- Shimmer skeletons while loading.

---

## 9. Navigation Structure

Bottom Navigation (Home, Courses, Tests, Notifications, Profile) + nested navigation for course browsing and test flow.

---

## 10. Admin Dashboard (Next.js)

Role-based: Super Admin, Content Manager, Teacher. Server-side Firebase Admin SDK (never exposed to client). Routes:
- `/dashboard` — stats & recent activity
- `/courses` — CRUD courses/chapters/lessons
- `/materials` — upload PDFs/images
- `/examinations` — create MCQ tests, manage questions, view results
- `/notices` — publish & send push notifications
- `/students` — view & manage student access
- `/settings` — institute branding & app config

---
