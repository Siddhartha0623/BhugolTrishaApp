# PHASE 1 — Firebase Configuration Requirements

**Project:** Bhugol Trisha — Premium Educational Android Application

---

## 1. Firebase Project Provisioning

Create a Firebase project (e.g., `bhugol-trisha`) via the Firebase Console and enable the following services:

| Service | Purpose |
|---|---|
| Authentication | Email/password, Google Sign-In, Phone (optional) |
| Cloud Firestore | Primary NoSQL database |
| Cloud Storage | PDFs, images, videos, teacher photo, logo, banners |
| Cloud Messaging (FCM) | Push notifications |
| App Check | Abuse protection for Firestore & Storage |
| Crashlytics | Crash reporting |
| Performance Monitoring | App startup & render metrics |
| Cloud Functions | Secure backend validation & admin operations |

### Configuration Files (do NOT commit secrets)

- `mobile_app/firebase_options.dart` — FlutterFire client config (API key, project ID, etc.). **Safe to commit** — these are public client identifiers.
- `admin_panel/.env.local` — Firebase Admin SDK credentials (service account JSON path). **Never commit.**
- `firebase/functions/.env` — Functions config. **Never commit.**

> **Rule:** Never expose Firebase Admin SDK credentials or service account private keys inside the mobile application. The Flutter app uses only client SDKs with security rules enforcing authorization.

---

## 2. Authentication Providers to Enable

In Firebase Console → Authentication → Sign-in method:

1. **Email/Password** — Enabled
2. **Google** — Enabled (configure SHA-1/SHA-256 certificate fingerprints for Android)
3. **Phone** — Disabled by default (enable when configured by institute)
4. **Anonymous** — Disabled (guest browsing uses no Auth, just public reads)

Add Android app: package name `com.bhugoltrisha.app`, register SHA-1 fingerprint from the debug/release keystore.

---

## 3. Cloud Storage Bucket Structure

```
gs://bhugol-trisha.appspot.com/
├── institute/
│   ├── logo.png
│   ├── teacher_photo.jpg
│   └── banners/
├── content/
│   ├── courses/{courseId}/cover.jpg
│   ├── chapters/{chapterId}/
│   ├── lessons/{lessonId}/
│   │   ├── notes.pdf
│   │   ├── diagram.png
│   │   └── lesson.mp4
│   └── study_materials/{materialId}/
│       ├── material.pdf
│       └── thumbnail.png
├── examinations/{examId}/
│   └── (attachments if any)
├── profiles/{userId}/profile.jpg
└── temp/                        # short-lived uploads
```

Storage Security Rules:
- Public read: `institute/`, `content/` (published materials only), `examinations/`
- Authenticated write: `profiles/{userId}/` (own profile only)
- Admin write: `content/`, `institute/` (via Admin SDK / Functions)
- No public write

---

## 4. Firestore Indexes Required (Composite)

| Collection | Fields | Query Type |
|---|---|---|
| `courses` | classId + isPublished + order | composite |
| `courses` | subjectId + isPublished + order | composite |
| `chapters` | courseId + isPublished + order | composite |
| `lessons` | chapterId + isPublished + order | composite |
| `study_materials` | classId + subjectId + isPublished + category | composite |
| `study_materials` | isPublished + createdAt (desc) | composite |
| `examinations` | classId + subjectId + isPublished | composite |
| `exam_results` | studentId + createdAt (desc) | composite |
| `exam_results` | examinationId + percentage (desc) | composite (leaderboard) |
| `notifications` | recipientId + isRead + createdAt (desc) | composite |
| `notifications` | recipientId + createdAt (desc) | composite |
| `bookmarks` | studentId + createdAt (desc) | composite |
| `notices` | isPublished + publishDate (desc) | composite |

Create indexes via Firebase Console or Firebase CLI (`firebase firestore:indexes`).

---

## 5. Cloud Functions (Secure Backend)

Deployed via Firebase CLI (TypeScript). Callable functions:

| Function | Purpose | Access |
|---|---|---|
| `createExamResult` | Validate & write exam result (server-side scoring) | Authenticated student |
| `sendPushNotification` | Send FCM to target audience | Admin only |
| `requestAccountDeletion` | Mark user account for deletion | Authenticated student |
| `updateInstituteSettings` | Update branding/config | Admin only |
| `publishNotice` | Create notice + trigger FCM | Admin only |

**Rule:** Exam scoring must never be trusted from the client. The client submits answers; the function recomputes the score from `questions` collection and writes `exam_results`.

---

## 6. App Check Configuration

- Register Android app with Play Integrity (or Device Check for iOS).
- Enforce App Check on Firestore and Storage in production.
- During development, use debug token temporarily.

---

## 7. Environment Variables Summary

| Variable | Location | Sensitivity |
|---|---|---|
| `FIREBASE_API_KEY` | `firebase_options.dart` | Public (client) |
| `FIREBASE_AUTH_DOMAIN` | `firebase_options.dart` | Public |
| `FIREBASE_PROJECT_ID` | `firebase_options.dart` | Public |
| `FIREBASE_STORAGE_BUCKET` | `firebase_options.dart` | Public |
| `FIREBASE_MESSAGING_SENDER_ID` | `firebase_options.dart` | Public |
| `FIREBASE_APP_ID` | `firebase_options.dart` | Public |
| `FIREBASE_ADMIN_SERVICE_ACCOUNT` | admin `.env` / functions | **SECRET** |
| `FCM_SERVER_KEY` | functions env | **SECRET** |

---

## 8. Next Steps for Firebase Setup

1. Create Firebase project `bhugol-trisha`.
2. Register Android app (`com.bhugoltrisha.app`) and download `google-services.json` → `mobile_app/android/app/`.
3. Enable Auth providers (Email/Password, Google).
4. Create Firestore database (Native mode, start in locked mode → then deploy security rules).
5. Create Storage bucket and upload institute assets.
6. Enable App Check (Play Integrity).
7. Enable Crashlytics & Performance Monitoring.
8. Deploy security rules (`firestore.rules`, `storage.rules`) via Firebase CLI.
9. Deploy Cloud Functions.
10. Generate `firebase_options.dart` via `flutterfire configure`.

---
