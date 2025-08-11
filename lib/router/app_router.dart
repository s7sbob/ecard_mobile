import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/providers/auth_provider.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/register_screen.dart';
import '../../presentation/screens/dashboard/dashboard_screen.dart';
import '../../presentation/screens/cards/cards_screen.dart';
import '../../presentation/screens/cards/card_create_screen.dart';
import '../../presentation/screens/cards/card_view_screen.dart';
import '../../presentation/screens/contacts/contacts_screen.dart';
import '../../presentation/screens/jobs/jobs_screen.dart';
import '../../presentation/screens/qr/qr_generator_screen.dart';
import '../../presentation/screens/analytics/analytics_screen.dart';
import '../../presentation/screens/cv/cv_builder_screen.dart';
import '../../presentation/screens/landing/landing_pages_screen.dart';
import '../../presentation/screens/settings/settings_screen.dart';
import '../../presentation/screens/payment/payment_screen.dart';
import '../../presentation/screens/main/main_layout.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/dashboard',
    redirect: (context, state) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final isLoggedIn = authProvider.isAuthenticated;
      
      final currentLocation = state.matchedLocation;
      
      // Auth routes
      if (currentLocation == '/login' || currentLocation == '/register') {
        return isLoggedIn ? '/dashboard' : null;
      }
      
      // Protected routes
      if (!isLoggedIn) {
        return '/login';
      }
      
      return null;
    },
    routes: [
      // Auth routes (بدون Bottom Navigation)
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Main app routes (مع Bottom Navigation)
      ShellRoute(
        builder: (context, state, child) => MainLayout(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/cards',
            builder: (context, state) => const CardsScreen(),
          ),
          GoRoute(
            path: '/cards/create',
            builder: (context, state) => const CardCreateScreen(),
          ),
          GoRoute(
            path: '/cards/:cardId',
            builder: (context, state) {
              final cardId = state.pathParameters['cardId']!;
              return CardViewScreen(cardId: cardId);
            },
          ),
          GoRoute(
            path: '/contacts',
            builder: (context, state) => const ContactsScreen(),
          ),
          GoRoute(
            path: '/qr-generator',
            builder: (context, state) => const QRGeneratorScreen(),
          ),
          GoRoute(
            path: '/analytics',
            builder: (context, state) => const AnalyticsScreen(),
          ),
          GoRoute(
            path: '/jobs',
            builder: (context, state) => const JobsScreen(),
          ),
          GoRoute(
            path: '/cv-builder',
            builder: (context, state) => const CVBuilderScreen(),
          ),
          GoRoute(
            path: '/landing-pages',
            builder: (context, state) => const LandingPagesScreen(),
          ),
          GoRoute(
            path: '/payment',
            builder: (context, state) => const PaymentScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
}
