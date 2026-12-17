import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// Centralized Firebase services initialization and management.
class FirebaseService {
  FirebaseService._internal();
  static final FirebaseService instance = FirebaseService._internal();

  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  final Logger _logger = Logger();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    try {
      // Set up Crashlytics error handler
      FlutterError.onError = (FlutterErrorDetails details) {
        FirebaseCrashlytics.instance.recordFlutterError(details, fatal: true);
      };

      // Initialize FCM
      await _setupFCM();

      _initialized = true;
      _logger.i('FirebaseService initialized successfully');
    } catch (e, stack) {
      _logger.e('Failed to initialize FirebaseService', error: e, stackTrace: stack);
      FirebaseCrashlytics.instance.recordError(e, stack, reason: e.toString());
      rethrow;
    }
  }

  Future<void> _setupFCM() async {
    try {
      // Request notification permissions (iOS)
      if (!kIsWeb) {
        await messaging.requestPermission();
      }

      final fcmToken = await messaging.getToken();
      _logger.i('FCM Token: $fcmToken');

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        _logger.i('Got a message whilst in the foreground!');
        _logger.i('Message data: ${message.data}');

        if (message.notification != null) {
          _logger.i(
            'Message also contained a notification: ${message.notification}',
          );
        }
      });

      // Handle messages when app is opened from background
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        _logger.i('New onMessageOpenedApp was published!');
      });
    } catch (e, stack) {
      _logger.e('FCM setup failed', error: e, stackTrace: stack);
      FirebaseCrashlytics.instance.recordError(e, stack, reason: e.toString());
    }
  }

  /// Get the current authenticated user
  User? get currentUser => auth.currentUser;

  /// Check if user is authenticated
  bool get isAuthenticated => auth.currentUser != null;

  /// Stream of authentication state changes
  Stream<User?> get authStateChanges => auth.authStateChanges();
}
