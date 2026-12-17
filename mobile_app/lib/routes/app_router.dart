import 'package:go_router/go_router.dart';

import 'package:bhugol_trisha/features/auth/screens/login_screen.dart';
import 'package:bhugol_trisha/features/auth/screens/register_screen.dart';
import 'package:bhugol_trisha/features/auth/screens/splash_screen.dart';
import 'package:bhugol_trisha/features/courses/screens/course_browser_screen.dart';
import 'package:bhugol_trisha/features/home/screens/home_screen.dart';
import 'package:bhugol_trisha/features/study_materials/screens/study_materials_screen.dart';
import 'package:bhugol_trisha/features/examinations/screens/exam_browser_screen.dart';
import 'package:bhugol_trisha/features/notices/screens/notice_board_screen.dart';
import 'package:bhugol_trisha/features/notifications/screens/notification_history_screen.dart';
import 'package:bhugol_trisha/features/profile/screens/profile_screen.dart';

/// App router configuration using go_router.
final GoRouter router = GoRouter(
  initialLocation: '/splash',
  routes: [
    // Auth flow
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),

    // Main app routes
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/courses',
      builder: (context, state) => const CourseBrowserScreen(),
    ),
    GoRoute(
      path: '/study-materials',
      builder: (context, state) => const StudyMaterialsScreen(),
    ),
    GoRoute(
      path: '/exams',
      builder: (context, state) => const ExamBrowserScreen(),
    ),
    GoRoute(
      path: '/notices',
      builder: (context, state) => const NoticeBoardScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationHistoryScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);
