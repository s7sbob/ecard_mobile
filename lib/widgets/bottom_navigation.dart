import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ الطريقة الصحيحة للحصول على المكان الحالي
    final currentLocation = GoRouterState.of(context).uri.toString();
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 12.h,
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                icon: Icons.dashboard,
                label: 'الرئيسية',
                route: '/dashboard',
                isActive: currentLocation == '/dashboard',
              ),
              _buildNavItem(
                context,
                icon: Icons.credit_card,
                label: 'البطاقات',
                route: '/cards',
                isActive: currentLocation.startsWith('/cards'),
              ),
              _buildNavItem(
                context,
                icon: Icons.qr_code,
                label: 'QR',
                route: '/qr-generator',
                isActive: currentLocation.startsWith('/qr-generator'),
              ),
              _buildNavItem(
                context,
                icon: Icons.people,
                label: 'جهات الاتصال',
                route: '/contacts',
                isActive: currentLocation.startsWith('/contacts'),
              ),
              _buildNavItem(
                context,
                icon: Icons.more_horiz,
                label: 'المزيد',
                route: '/more',
                isActive: currentLocation.startsWith('/more'),
                isMore: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
    required bool isActive,
    bool isMore = false,
  }) {
    return GestureDetector(
      onTap: () {
        if (isMore) {
          _showMoreBottomSheet(context);
        } else {
          context.go(route);
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: isActive 
              ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive 
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey.shade600,
              size: 6.w,
            ),
            SizedBox(height: 0.5.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 2.8.w,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: isActive 
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMoreBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            children: [
              // Handle bar
              Container(
                width: 12.w,
                height: 1.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              SizedBox(height: 3.h),
              
              Text(
                'المزيد من الصفحات',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              SizedBox(height: 3.h),
              
              Expanded(
                child: GridView.count(
                  controller: scrollController,
                  crossAxisCount: 3,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 4.w,
                  mainAxisSpacing: 3.h,
                  children: [
                    _buildMoreItem(
                      context,
                      icon: Icons.analytics,
                      label: 'التحليلات',
                      route: '/analytics',
                      color: Colors.blue,
                    ),
                    _buildMoreItem(
                      context,
                      icon: Icons.work,
                      label: 'الوظائف',
                      route: '/jobs',
                      color: Colors.green,
                    ),
                    _buildMoreItem(
                      context,
                      icon: Icons.description,
                      label: 'منشئ السيرة',
                      route: '/cv-builder',
                      color: Colors.orange,
                    ),
                    _buildMoreItem(
                      context,
                      icon: Icons.web,
                      label: 'صفحات الهبوط',
                      route: '/landing-pages',
                      color: Colors.purple,
                    ),
                    _buildMoreItem(
                      context,
                      icon: Icons.payment,
                      label: 'الاشتراكات',
                      route: '/payment',
                      color: Colors.teal,
                    ),
                    _buildMoreItem(
                      context,
                      icon: Icons.settings,
                      label: 'الإعدادات',
                      route: '/settings',
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoreItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        context.go(route);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 7.w,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 3.w,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
