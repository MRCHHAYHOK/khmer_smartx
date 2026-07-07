import 'package:go_router/go_router.dart';

import '../features/home/views/home_screen.dart';
import '../features/splash/views/splash_screen.dart';
import '../features/qr/views/qr_screen.dart';
import '../features/pdf/views/pdf_screen.dart';
import '../features/image/views/image_screen.dart';
import '../features/calendar/views/calendar_screen.dart';
import '../features/settings/views/settings_screen.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),

      GoRoute(
        path: '/qr',
        builder: (context, state) => const QrScreen(),
      ),

      GoRoute(
        path: '/pdf',
        builder: (context, state) => const PdfScreen(),
      ),

      GoRoute(
        path: '/image',
        builder: (context, state) => const ImageScreen(),
      ),

      GoRoute(
        path: '/calendar',
        builder: (context, state) => const CalendarScreen(),
      ),

      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}