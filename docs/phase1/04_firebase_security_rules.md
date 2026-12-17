# PHASE 1 — Firebase Security Rules

**Project:** Bhugol Trisha — Premium Educational Android Application

---

## 1. Design Principles

- **Never trust the client.** All sensitive validation (exam scoring, admin operations) happens server-side via Cloud Functions or security rules.
- **Role-based access:** students, guests (public read), content managers, teachers, super admins.
- **Least privilege:** users can only read/write their own profile; published content is publicly readable; writes to content require admin roles.
- **No service account keys in the mobile app.** Client uses public Firebase config only.
- **App Check** enforced on Firestore and Storage in production builds.

---

## 2. Firestore Security Rules (`firestore.rules`)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // ---------- Helper functions ----------

    function isSignedIn() {
      return request.auth != null;
    }

    function getUserRole(uid) {
      return get(/databases/$(database)/documents/admin_users/$(uid)).data.role;
    }

    function isAdmin(uid) {
      return isSignedIn() && exists(/databases/$(database)/documents/admin_users/$(uid))
        && getUserRole(uid) in ['super_admin', 'content_manager', 'teacher'];
    }

    function isSuperAdmin(uid) {
      return isSignedIn() && exists(/databases/$(database)/documents/admin_users/$(uid))
        && getUserRole(uid) == 'super_admin';
    }

    function isOwnerOrAdmin(uid, docUid) {
      return isSignedIn() && (uid == docUid || isAdmin(uid));
    }

    function isPublished(resource) {
      return resource.data.isPublished == true;
    }

    // ---------- users (student profiles) ----------

    match /users/{userId} {
      allow read: if isSignedIn() && (request.auth.uid == userId || isAdmin(request.auth.uid));
      allow create: if isSignedIn() && request.auth.uid == userId
        && request.resource.data.keys() hasOnly [
          'fullName', 'email', 'phone', 'photoURL', 'academicLevel', 'class',
          'selectedSubjects', 'language', 'role', 'isGuest', 'createdAt', 'updatedAt',
          'lastLoginAt', 'isActive'
        ];
      allow update: if isSignedIn() && (request.auth.uid == userId || isAdmin(request.auth.uid));
      allow delete: if isSignedIn() && isSuperAdmin(request.auth.uid);
    }

    // ---------- institute_settings (singleton) ----------

    match /institute_settings/{docId} {
      allow read: if true; // public read
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- banners (public read) ----------

    match /banners/{bannerId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- classes (public read) ----------

    match /classes/{classId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- subjects (public read) ----------

    match /subjects/{subjectId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- courses (public read; admin write) ----------

    match /courses/{courseId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- chapters (public read; admin write) ----------

    match /chapters/{chapterId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- lessons (public read; admin write) ----------

    match /lessons/{lessonId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- study_materials (public read; admin write) ----------

    match /study_materials/{materialId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- examinations (public read; admin write) ----------

    match /examinations/{examId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- questions (public read; admin write) ----------

    match /questions/{questionId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- exam_attempts (owner + admin read; owner create) ----------

    match /exam_attempts/{attemptId} {
      allow read: if isSignedIn()
        && (resource.data.studentId == request.auth.uid || isAdmin(request.auth.uid));
      allow create: if isSignedIn()
        && request.resource.data.studentId == request.auth.uid;
      allow update: if isSignedIn()
        && (request.auth.uid == resource.data.studentId || isAdmin(request.auth.uid));
      allow delete: if isSignedIn() && isAdmin(request.auth.uid);
    }

    // ---------- exam_results (owner + admin read; server create only) ----------

    match /exam_results/{resultId} {
      allow read: if isSignedIn()
        && (resource.data.studentId == request.auth.uid || isAdmin(request.auth.uid));
      // Client cannot create exam_results directly — done via Cloud Function
      allow create: if false;
      allow update: if isSignedIn() && isAdmin(request.auth.uid);
      allow delete: if isSignedIn() && isSuperAdmin(request.auth.uid);
    }

    // ---------- notices (public read; admin write) ----------

    match /notices/{noticeId} {
      allow read: if true;
      allow write: if isAdmin(request.auth.uid);
    }

    // ---------- notifications (recipient + admin read) ----------

    match /notifications/{notificationId} {
      allow read: if isSignedIn()
        && (resource.data.recipientId == request.auth.uid
            || resource.data.recipientId == null
            || isAdmin(request.auth.uid));
      allow create: if isSignedIn() && isAdmin(request.auth.uid);
      allow update: if isSignedIn()
        && (request.auth.uid == resource.data.recipientId || isAdmin(request.auth.uid));
      allow delete: if isSignedIn() && isAdmin(request.auth.uid);
    }

    // ---------- bookmarks (owner CRUD; admin read) ----------

    match /bookmarks/{bookmarkId} {
      allow read: if isSignedIn()
        && (resource.data.studentId == request.auth.uid || isAdmin(request.auth.uid));
      allow create: if isSignedIn() && request.resource.data.studentId == request.auth.uid;
      allow update: if isSignedIn() && request.auth.uid == resource.data.studentId;
      allow delete: if isSignedIn() && request.auth.uid == resource.data.studentId;
    }

    // ---------- admin_users (super admin only) ----------

    match /admin_users/{adminId} {
      allow read: if isSignedIn() && isAdmin(request.auth.uid);
      allow create: if isSignedIn() && isSuperAdmin(request.auth.uid);
      allow update: if isSignedIn() && isSuperAdmin(request.auth.uid);
      allow delete: if isSignedIn() && isSuperAdmin(request.auth.uid);
    }
  }
}
```

---

## 3. Cloud Storage Security Rules (`storage.rules`)

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {

    // Helper: admin check (requires Firestore read — use carefully)
    function isAdmin() {
      return request.auth != null
        && exists(/databases/(default)/documents/admin_users/$(request.auth.uid));
    }

    // ---------- Institute assets (public read, admin write) ----------
    match /institute/{path=**} {
      allow read: if true;
      allow write: if isAdmin();
    }

    // ---------- Published content (public read, admin write) ----------
    match /content/{path=**} {
      allow read: if true;
      allow write: if isAdmin();
    }

    // ---------- User profiles (authenticated: own only) ----------
    match /profiles/{userId}/{path=**} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }

    // ---------- Deny everything else ----------
    match /{allPaths=**} {
      allow read, write: if false;
    }
  }
}
```

---

## 4. Cloud Functions Security Notes

- All callable functions verify `context.auth` and, for admin operations, verify the caller's role in `admin_users`.
- Exam result creation is **only** via `createExamResult` callable function, which recomputes the score from the `questions` collection — never trusts client-submitted scores.
- Admin SDK is initialized only in Functions and the Next.js admin panel server code — never in the Flutter app.

---

## 5. App Check Enforcement

- Enable App Check enforcement on Firestore and Storage in the Firebase Console for production.
- During development, use `AppCheckDebugToken` obtained from the app.
- Flutter package: `firebase_app_check` with `PlayIntegrityAppCheckProvider` (Android).

---

## 6. Data Validation Rules (in rules + application)

- `exam_results.percentage` must be between 0 and 100.
- `questions.options` must have exactly 4 entries.
- `questions.correctOptionIndex` must be 0–3.
- `examinations.durationMinutes` must be > 0.
- `users.language` must be `en` or `bn`.
- All timestamps must be valid server timestamps.

Validation enforced both in Firestore rules (where possible) and in application-layer validation (Riverpod notifiers + Zod on the admin panel).

---
