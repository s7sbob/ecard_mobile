import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/auth_provider.dart';
import '../../../widgets/bottom_navigation.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        if (authProvider.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // إذا المستخدم مش مسجل دخول، اعرض الصفحة بدون Bottom Navigation
        if (!authProvider.isAuthenticated) {
          return child;
        }

        // إذا المستخدم مسجل دخول، اعرض Bottom Navigation
        return Scaffold(
          body: child,
          bottomNavigationBar: _shouldShowBottomNav(context) 
              ? const BottomNavigation() 
              : null,
        );
      },
    );
  }

  // تحديد الصفحات اللي مش محتاجة Bottom Navigation
  bool _shouldShowBottomNav(BuildContext context) {
    // ✅ الطريقة الصحيحة للحصول على المكان الحالي
    final currentLocation = GoRouterState.of(context).uri.toString();
    
    // الصفحات اللي مش محتاجة Bottom Navigation
    final excludedRoutes = [
      '/login',
      '/register',
      '/onboarding',
    ];

    // تحقق من المسارات المستبعدة
    for (String route in excludedRoutes) {
      if (currentLocation.startsWith(route)) {
        return false;
      }
    }

    return true;
  }
}
