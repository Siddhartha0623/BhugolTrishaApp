import 'package:firebase_core/firebase_core.dart';

/// Firebase configuration options for Bhugol Trisha.
///
/// IMPORTANT: Replace these placeholder values with the actual values
/// from your google-services.json file downloaded from Firebase Console.
///
/// To get these values:
/// 1. Go to Firebase Console (https://console.firebase.google.com/)
/// 2. Select your project (bhugol-trisha)
/// 3. Go to Project Settings > General > Your apps > Android app
/// 4. Download google-services.json
/// 5. Copy the values below from that file
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: 'REPLACE_WITH_YOUR_API_KEY',
      authDomain: 'bhugol-trisha.firebaseapp.com',
      projectId: 'bhugol-trisha',
      storageBucket: 'bhugol-trisha.appspot.com',
      messagingSenderId: 'REPLACE_WITH_YOUR_MESSAGING_SENDER_ID',
      appId: 'REPLACE_WITH_YOUR_APP_ID',
    );
  }
}
