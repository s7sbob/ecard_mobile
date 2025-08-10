import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/onboarding_flow/onboarding_flow.dart';
import '../presentation/profile_settings/profile_settings.dart';
import '../presentation/business_card_creation/business_card_creation.dart';
import '../presentation/dashboard_home/dashboard_home.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splash = '/splash-screen';
  static const String login = '/login-screen';
  static const String onboardingFlow = '/onboarding-flow';
  static const String profileSettings = '/profile-settings';
  static const String businessCardCreation = '/business-card-creation';
  static const String dashboardHome = '/dashboard-home';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    onboardingFlow: (context) => const OnboardingFlow(),
    profileSettings: (context) => const ProfileSettings(),
    businessCardCreation: (context) => const BusinessCardCreation(),
    dashboardHome: (context) => const DashboardHome(),
    // TODO: Add your other routes here
  };
}
