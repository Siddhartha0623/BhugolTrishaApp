import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Localizations for Bhugol Trisha app.
/// Provides English and Bengali translations.
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // English strings (default)
  static const Map<String, String> _enStrings = {
    'appTitle': 'Bhugol Trisha',
    'welcome': 'Welcome',
    'welcomeMessage': 'Welcome to Bhugol Trisha',
    'teacherIntroduction':
        'Learn Geography, Bengali, and History with Ashim Panja',
    'noticeBoard': 'Notice Board',
    'latestAnnouncements': 'Latest Announcements',
    'examinationNotices': 'Examination Notices',
    'admissionNotices': 'Admission Notices',
    'importantUpdates': 'Important Updates',
    'quickAccess': 'Quick Access',
    'allCourses': 'All Courses',
    'studyMaterials': 'Study Materials',
    'suggestions': 'Suggestions',
    'previousYearQuestions': 'Previous Year Questions',
    'modelSets': 'Model Sets',
    'freeMcqTests': 'Free MCQ Tests',
    'onlineClasses': 'Online Classes',
    'importantLinks': 'Important Links',
    'popularCourses': 'Popular Courses',
    'home': 'Home',
    'courses': 'Courses',
    'tests': 'Tests',
    'notifications': 'Notifications',
    'profile': 'Profile',
    'login': 'Login',
    'register': 'Register',
    'logout': 'Logout',
    'email': 'Email',
    'password': 'Password',
    'confirmPassword': 'Confirm Password',
    'fullName': 'Full Name',
    'phone': 'Phone Number',
    'academicLevel': 'Academic Level',
    'classLabel': 'Class',
    'subjects': 'Subjects',
    'selectSubjects': 'Select Subjects',
    'geography': 'Geography',
    'bengali': 'Bengali',
    'history': 'History',
    'language': 'Language',
    'english': 'English',
    'bengaliLanguage': 'বাংলা',
    'settings': 'Settings',
    'profileSettings': 'Profile Settings',
    'editProfile': 'Edit Profile',
    'changeLanguage': 'Change Language',
    'darkMode': 'Dark Mode',
    'notificationsEnabled': 'Notifications',
    'accountDeletion': 'Delete Account',
    'accountDeletionConfirm':
        'Are you sure you want to delete your account? This action cannot be undone.',
    'delete': 'Delete',
    'cancel': 'Cancel',
    'save': 'Save',
    'submit': 'Submit',
    'loading': 'Loading...',
    'error': 'Error',
    'success': 'Success',
    'tryAgain': 'Try Again',
    'noData': 'No data available',
    'search': 'Search',
    'filter': 'Filter',
    'bookmark': 'Bookmark',
    'bookmarked': 'Bookmarked',
    'recentlyViewed': 'Recently Viewed',
    'download': 'Download',
    'view': 'View',
    'test': 'Test',
    'startTest': 'Start Test',
    'timeRemaining': 'Time Remaining',
    'score': 'Score',
    'result': 'Result',
    'correct': 'Correct',
    'wrong': 'Wrong',
    'explanation': 'Explanation',
    'leaderboard': 'Leaderboard',
    'rank': 'Rank',
    'performance': 'Performance',
    'testHistory': 'Test History',
    'enrolledCourses': 'Enrolled Courses',
    'completedLessons': 'Completed Lessons',
    'bookmarkedMaterials': 'Bookmarked Materials',
    'adminPanel': 'Admin Panel',
    'teacher': 'Teacher',
    'teacherName': 'Ashim Panja',
    'instituteName': 'Bhugol Trisha',
    'guestMode': 'Guest Mode',
    'loginRequired': 'Login required',
    'loginRequiredMessage': 'Please login to access this feature',
    'offline': 'Offline',
    'online': 'Online',
    'internetConnection': 'No internet connection',
    'version': 'Version',
    'contactUs': 'Contact Us',
    'about': 'About',
    'privacyPolicy': 'Privacy Policy',
    'termsOfService': 'Terms of Service',
  };

  // Bengali strings
  static const Map<String, String> _bnStrings = {
    'appTitle': 'ভugel ত্রিশা',
    'welcome': 'স্বাগতম',
    'welcomeMessage': 'ভugel ত্রিশায় আপনাকে স্বাগতম',
    'teacherIntroduction':
        'অশীম পজারের সাথে ভূগোল, বাংলা এবং ইতিহাস শিখুন',
    'noticeBoard': 'নোটিশ বোর্ড',
    'latestAnnouncements': 'সর্বশেষ ঘোষণাসমূহ',
    'examinationNotices': 'পরীক্ষার নোটিস',
    'admissionNotices': 'ভর্তির নোটিস',
    'importantUpdates': 'গুরুত্বপূর্ণ আপডেট',
    'quickAccess': 'দ্রুত অ্যাক্সেস',
    'allCourses': 'সব কোর্স',
    'studyMaterials': 'পাঠ্য সামগ্রী',
    'suggestions': 'পরামর্শ',
    'previousYearQuestions': 'অতীতেরcedented প্রশ্ন',
    'modelSets': 'মডেল সেট',
    'freeMcqTests': 'বিনামূল্যে এমসিকিউ টেস্ট',
    'onlineClasses': 'অনলাইন ক্লাস',
    'importantLinks': 'গুরুত্বপূর্ণ লিঙ্ক',
    'popularCourses': 'জনপ্রিয় কোর্স',
    'home': 'হোম',
    'courses': 'কোর্স',
    'tests': 'টেস্ট',
    'notifications': 'নোটিফিকেশন',
    'profile': 'প্রোফাইল',
    'login': 'লগইন',
    'register': 'নিবন্ধন',
    'logout': 'লগআউট',
    'email': 'ইমেইল',
    'password': 'পাসওয়ার্ড',
    'confirmPassword': 'পাসওয়ার্ড নিশ্চিত করুন',
    'fullName': 'পূর্ণ নাম',
    'phone': 'ফোন নম্বর',
    'academicLevel': 'শিক্ষা স্তর',
    'classLabel': 'শ্রেণী',
    'subjects': 'বিষয়',
    'selectSubjects': 'বিষয় নির্বাচন করুন',
    'geography': 'ভূগোল',
    'bengali': 'বাংলা',
    'history': 'ইতিহাস',
    'language': 'ভাষা',
    'english': 'ইংরেজি',
    'bengaliLanguage': 'বাংলা',
    'settings': 'সெட்டிங்ஸ்',
    'profileSettings': 'প্রোফাইল সెట్టিংস',
    'editProfile': 'প্রোফাইল সম্পাদনা',
    'changeLanguage': 'ভাষা পরিবর্তন',
    'darkMode': 'ডার্ক মোড',
    'notificationsEnabled': 'নোটিফিকেশন',
    'accountDeletion': 'অ্যাকাউন্ট মুছুন',
    'accountDeletionConfirm':
        'আপনি কি নিশ্চিত যে আপনি আপনার অ্যাকাউন্ট মুছতে চান? এই কার্যটি রদ করা যাবে না।',
    'delete': 'মুছুন',
    'cancel': 'বাতিল',
    'save': 'সংরক্ষণ',
    'submit': 'জমা দিন',
    'loading': 'লোড হচ্ছে...',
    'error': 'ভুল',
    'success': 'সফল',
    'tryAgain': 'পুনরায় চেষ্টা করুন',
    'noData': 'কোন ডেটা নেই',
    'search': 'খুঁজুন',
    'filter': 'ফিল্টার',
    'bookmark': 'বুকমার্ক',
    'bookmarked': 'বুকমার্ক করা',
    'recentlyViewed': 'हाल ही देखी गई',
    'download': 'ডাউনলোড',
    'view': 'দেখুন',
    'test': 'টেস্ট',
    'startTest': 'টেস্ট শুরু করুন',
    'timeRemaining': 'বাকি সময়',
    'score': 'স্কোর',
    'result': 'ফলাফল',
    'correct': 'সঠিক',
    'wrong': 'ভুল',
    'explanation': 'ব্যাখ্যা',
    'leaderboard': 'লিডারবোর্ড',
    'rank': 'র‍্যাঙ্ক',
    'performance': 'কাজের কারguzari',
    'testHistory': 'টেস্ট ইতিহাস',
    'enrolledCourses': 'নিবন্ধিত কোর্স',
    'completedLessons': 'সম্পন্ন পাঠ',
    'bookmarkedMaterials': 'বুকমার्क করা সামগ্রী',
    'adminPanel': 'অ্যাডমিন প্যানেল',
    'teacher': 'শিক্ষক',
    'teacherName': 'অশীম পজা',
    'instituteName': 'ভugel ত্রিশা',
    'guestMode': 'অতিথি মোড',
    'loginRequired': 'লগইন প্রয়োজন',
    'loginRequiredMessage': 'এই ফीचার অ্যাক্সেস করার জন্য লগইন করুন',
    'offline': 'অফলাইন',
    'online': 'অনলাইন',
    'internetConnection': 'ইন্টারনেট সংযোগ নেই',
    'version': 'সংস্করণ',
    'contactUs': 'আমাদের সাথে যোগাযোগ করুন',
    'about': 'বিষয় বা',
    'privacyPolicy': 'গোপনীয়তা নীতি',
    'termsOfService': 'সেবা শর্তাবলী',
  };

  String get appTitle => _getString('appTitle');
  String get welcome => _getString('welcome');
  String get welcomeMessage => _getString('welcomeMessage');
  String get teacherIntroduction => _getString('teacherIntroduction');
  String get noticeBoard => _getString('noticeBoard');
  String get latestAnnouncements => _getString('latestAnnouncements');
  String get examinationNotices => _getString('examinationNotices');
  String get admissionNotices => _getString('admissionNotices');
  String get importantUpdates => _getString('importantUpdates');
  String get quickAccess => _getString('quickAccess');
  String get allCourses => _getString('allCourses');
  String get studyMaterials => _getString('studyMaterials');
  String get suggestions => _getString('suggestions');
  String get previousYearQuestions => _getString('previousYearQuestions');
  String get modelSets => _getString('modelSets');
  String get freeMcqTests => _getString('freeMcqTests');
  String get onlineClasses => _getString('onlineClasses');
  String get importantLinks => _getString('importantLinks');
  String get popularCourses => _getString('popularCourses');
  String get home => _getString('home');
  String get courses => _getString('courses');
  String get tests => _getString('tests');
  String get notifications => _getString('notifications');
  String get profile => _getString('profile');
  String get login => _getString('login');
  String get register => _getString('register');
  String get logout => _getString('logout');
  String get email => _getString('email');
  String get password => _getString('password');
  String get confirmPassword => _getString('confirmPassword');
  String get fullName => _getString('fullName');
  String get phone => _getString('phone');
  String get academicLevel => _getString('academicLevel');
  String get classLabel => _getString('classLabel');
  String get subjects => _getString('subjects');
  String get selectSubjects => _getString('selectSubjects');
  String get geography => _getString('geography');
  String get bengali => _getString('bengali');
  String get history => _getString('history');
  String get language => _getString('language');
  String get english => _getString('english');
  String get bengaliLanguage => _getString('bengaliLanguage');
  String get settings => _getString('settings');
  String get profileSettings => _getString('profileSettings');
  String get editProfile => _getString('editProfile');
  String get changeLanguage => _getString('changeLanguage');
  String get darkMode => _getString('darkMode');
  String get notificationsEnabled => _getString('notificationsEnabled');
  String get accountDeletion => _getString('accountDeletion');
  String get accountDeletionConfirm => _getString('accountDeletionConfirm');
  String get delete => _getString('delete');
  String get cancel => _getString('cancel');
  String get save => _getString('save');
  String get submit => _getString('submit');
  String get loading => _getString('loading');
  String get error => _getString('error');
  String get success => _getString('success');
  String get tryAgain => _getString('tryAgain');
  String get noData => _getString('noData');
  String get search => _getString('search');
  String get filter => _getString('filter');
  String get bookmark => _getString('bookmark');
  String get bookmarked => _getString('bookmarked');
  String get recentlyViewed => _getString('recentlyViewed');
  String get download => _getString('download');
  String get view => _getString('view');
  String get test => _getString('test');
  String get startTest => _getString('startTest');
  String get timeRemaining => _getString('timeRemaining');
  String get score => _getString('score');
  String get result => _getString('result');
  String get correct => _getString('correct');
  String get wrong => _getString('wrong');
  String get explanation => _getString('explanation');
  String get leaderboard => _getString('leaderboard');
  String get rank => _getString('rank');
  String get performance => _getString('performance');
  String get testHistory => _getString('testHistory');
  String get enrolledCourses => _getString('enrolledCourses');
  String get completedLessons => _getString('completedLessons');
  String get bookmarkedMaterials => _getString('bookmarkedMaterials');
  String get adminPanel => _getString('adminPanel');
  String get teacher => _getString('teacher');
  String get teacherName => _getString('teacherName');
  String get instituteName => _getString('instituteName');
  String get guestMode => _getString('guestMode');
  String get loginRequired => _getString('loginRequired');
  String get loginRequiredMessage => _getString('loginRequiredMessage');
  String get offline => _getString('offline');
  String get online => _getString('online');
  String get internetConnection => _getString('internetConnection');
  String get version => _getString('version');
  String get contactUs => _getString('contactUs');
  String get about => _getString('about');
  String get privacyPolicy => _getString('privacyPolicy');
  String get termsOfService => _getString('termsOfService');

  String _getString(String key) {
    if (locale.languageCode == 'bn') {
      return _bnStrings[key] ?? _enStrings[key] ?? key;
    }
    return _enStrings[key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'bn'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
