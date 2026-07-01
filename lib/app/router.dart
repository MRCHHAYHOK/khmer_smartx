import 'package:go_router/go_router.dart';

import '../features/calendar/views/calendar_screen.dart';
import '../features/home/views/home_screen.dart';
import '../features/image/views/image_screen.dart';
import '../features/pdf/views/pdf_screen.dart';
import '../features/premium/views/premium_screen.dart';
import '../features/qr/views/qr_screen.dart';
import '../features/settings/views/settings_screen.dart';
import '../features/splash/views/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: <GoRoute>[
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/qr',
      name: 'qr',
      builder: (context, state) => const QrScreen(),
    ),
    GoRoute(
      path: '/pdf',
      name: 'pdf',
      builder: (context, state) => const PdfScreen(),
    ),
    GoRoute(
      path: '/image',
      name: 'image',
      builder: (context, state) => const ImageScreen(),
    ),
    GoRoute(
      path: '/calendar',
      name: 'calendar',
      builder: (context, state) => const CalendarScreen(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/premium',
      name: 'premium',
      builder: (context, state) => const PremiumScreen(),
    ),
  ],
  errorBuilder: (context, state) => const SplashScreen(),
);
