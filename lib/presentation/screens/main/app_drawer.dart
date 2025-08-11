import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../core/providers/auth_provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Consumer<AuthProvider>(
              builder: (context, authProvider, _) {
                final user = authProvider.user;
                return Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.primary.withOpacity(0.8),
                      ],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 8.w,
                        backgroundColor: Colors.white,
                        child: user?.avatar != null
                          ? ClipOval(
                              child: Image.network(
                                user!.avatar!,
                                width: 16.w,
                                height: 16.w,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Icon(
                                  Icons.person,
                                  size: 8.w,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            )
                          : Icon(
                              Icons.person,
                              size: 8.w,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        user?.name ?? 'المستخدم',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 4.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        user?.email ?? '',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 3.w,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _getSubscriptionText(user?.subscription ?? 'free'),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 2.5.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            
            // Menu Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                children: [
                  _DrawerItem(
                    icon: Icons.work_outline,
                    title: 'الوظائف',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/jobs');
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.file_copy_outlined,
                    title: 'منشئ السيرة',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/cv-builder');
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.language,
                    title: 'صفحات الهبوط',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/landing-pages');
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.qr_code_scanner,
                    title: 'مسح البطاقات',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/scan');
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.card_giftcard,
                    title: 'الإحالات',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/referrals');
                    },
                  ),
                  const Divider(),
                  _DrawerItem(
                    icon: Icons.crop,
                    title: 'ترقية الاشتراك',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/subscription');
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.settings,
                    title: 'الإعدادات',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/settings');
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.help_outline,
                    title: 'المساعدة والدعم',
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/support');
                    },
                  ),
                ],
              ),
            ),
            
            // Logout
            Container(
              padding: EdgeInsets.all(4.w),
              child: Consumer<AuthProvider>(
                builder: (context, authProvider, _) {
                  return ListTile(
                    leading: const Icon(Icons.logout, color: Colors.red),
                    title: const Text(
                      'تسجيل الخروج',
                      style: TextStyle(color: Colors.red),
                    ),
                    onTap: () async {
                      final shouldLogout = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('تأكيد تسجيل الخروج'),
                          content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('إلغاء'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('تسجيل الخروج'),
                            ),
                          ],
                        ),
                      );
                      
                      if (shouldLogout == true) {
                        Navigator.pop(context);
                        await authProvider.logout();
                        if (context.mounted) {
                          context.go('/login');
                        }
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getSubscriptionText(String subscription) {
    switch (subscription) {
      case 'core':
        return 'مزيون الأصيل';
      case 'pro':
        return 'مزيون برو';
      case 'pro-plus':
        return 'مزيون برو بلس';
      case 'business':
        return 'مزيون المؤسسي';
      default:
        return 'مجاني';
    }
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 0,
      contentPadding: EdgeInsets.symmetric(horizontal: 4.w),
    );
  }
}
