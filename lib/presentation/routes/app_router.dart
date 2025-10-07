import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/route_constants.dart';
import '../../core/theme/colors.dart';
import '../pages/home_page.dart';
import '../pages/onboarding_page.dart';
import '../pages/timetable_page.dart';
import '../pages/qr_page.dart';
import '../pages/settings_page.dart';
import '../pages/login_page.dart';

/// App router configuration using GoRouter
class AppRouter {
  static final GoRouter _router = GoRouter(
    initialLocation: RouteConstants.home,
    routes: [
      GoRoute(
        path: RouteConstants.home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: RouteConstants.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: RouteConstants.timetable,
        name: 'timetable',
        builder: (context, state) => const TimetablePage(),
      ),
      GoRoute(
        path: RouteConstants.qrCode,
        name: 'qr',
        builder: (context, state) => const QrPage(),
      ),
      GoRoute(
        path: RouteConstants.settings,
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: RouteConstants.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      
      // Placeholder routes for navbar items
      GoRoute(
        path: RouteConstants.chatbot,
        name: 'chatbot',
        builder: (context, state) => const _PlaceholderPage(title: 'Chatbot'),
      ),
      GoRoute(
        path: RouteConstants.account,
        name: 'account',
        builder: (context, state) => const _PlaceholderPage(title: 'Account'),
      ),
      GoRoute(
        path: RouteConstants.campusMap,
        name: 'campus-map',
        builder: (context, state) => const _PlaceholderPage(title: 'Campus Map'),
      ),
      GoRoute(
        path: RouteConstants.roomAvailability,
        name: 'room-availability',
        builder: (context, state) => const _PlaceholderPage(title: 'Room Availability'),
      ),
      GoRoute(
        path: RouteConstants.academicCalendar,
        name: 'academic-calendar',
        builder: (context, state) => const _PlaceholderPage(title: 'Academic Calendar'),
      ),
      GoRoute(
        path: RouteConstants.authenticator,
        name: 'authenticator',
        builder: (context, state) => const _PlaceholderPage(title: 'Authenticator'),
      ),
      GoRoute(
        path: RouteConstants.sportsFacilities,
        name: 'sports-facilities',
        builder: (context, state) => const _PlaceholderPage(title: 'Sports Facilities'),
      ),
      GoRoute(
        path: RouteConstants.contacts,
        name: 'contacts',
        builder: (context, state) => const _PlaceholderPage(title: 'Contacts'),
      ),
      GoRoute(
        path: RouteConstants.emergency,
        name: 'emergency',
        builder: (context, state) => const _PlaceholderPage(title: 'Emergency'),
      ),
      GoRoute(
        path: RouteConstants.news,
        name: 'news',
        builder: (context, state) => const _PlaceholderPage(title: 'News'),
      ),
      GoRoute(
        path: RouteConstants.cap,
        name: 'cap',
        builder: (context, state) => const _PlaceholderPage(title: 'CAP'),
      ),
      GoRoute(
        path: RouteConstants.cityuTube,
        name: 'cityutube',
        builder: (context, state) => const _PlaceholderPage(title: 'CityUTube'),
      ),
      GoRoute(
        path: RouteConstants.studentLife,
        name: 'student-life',
        builder: (context, state) => const _PlaceholderPage(title: 'Student Life'),
      ),
      GoRoute(
        path: RouteConstants.campus,
        name: 'campus',
        builder: (context, state) => const _PlaceholderPage(title: 'Campus'),
      ),
      GoRoute(
        path: RouteConstants.gradeReport,
        name: 'grade-report',
        builder: (context, state) => const _PlaceholderPage(title: 'Grade Report'),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: const Center(
        child: Text('Page not found'),
      ),
    ),
  );

  static GoRouter get router => _router;
}

/// Placeholder page for routes that are not yet implemented
class _PlaceholderPage extends StatelessWidget {
  final String title;

  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.construction,
              size: 64,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This page is under construction',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
