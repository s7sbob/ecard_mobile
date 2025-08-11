import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/app_provider.dart';
import '../../../core/providers/auth_provider.dart';
import '../../../widgets/dashboard_card.dart';
import '../../../widgets/quick_actions.dart';
import '../../../widgets/recent_activity.dart';
import '../../../widgets/stats_overview.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppProvider>(context, listen: false).initializeApp();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<AuthProvider>(
          builder: (context, authProvider, _) {
            return Text(
              'مرحباً، ${authProvider.user?.name?.split(' ').first ?? 'بك'}',
              style: TextStyle(
                fontSize: 5.w,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // عرض الإشعارات
            },
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // البحث
            },
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, _) {
          if (appProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await appProvider.initializeApp();
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // إحصائيات سريعة
                  const StatsOverview(),
                  
                  SizedBox(height: 3.h),
                  
                  // الإجراءات السريعة
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'الإجراءات السريعة',
                        style: TextStyle(
                          fontSize: 4.5.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go('/cards'),
                        child: const Text('عرض الكل'),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 2.h),
                  
                  const QuickActions(),
                  
                  SizedBox(height: 3.h),
                  
                  // البطاقات الحديثة
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'البطاقات الحديثة',
                        style: TextStyle(
                          fontSize: 4.5.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go('/cards'),
                        child: const Text('عرض الكل'),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 2.h),
                  
                  // قائمة البطاقات
                  if (appProvider.cards.isEmpty)
                    _buildEmptyState(context)
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: appProvider.cards.take(3).length,
                      itemBuilder: (context, index) {
                        final card = appProvider.cards[index];
                        return DashboardCard(card: card);
                      },
                    ),
                  
                  SizedBox(height: 3.h),
                  
                  // النشاط الأخير
                  Text(
                    'النشاط الأخير',
                    style: TextStyle(
                      fontSize: 4.5.w,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  SizedBox(height: 2.h),
                  
                  const RecentActivity(),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/cards/create'),
        icon: const Icon(Icons.add),
        label: const Text('بطاقة جديدة'),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.credit_card_outlined,
            size: 15.w,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.6),
          ),
          SizedBox(height: 2.h),
          Text(
            'لا توجد بطاقات حتى الآن',
            style: TextStyle(
              fontSize: 4.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'ابدأ رحلتك الرقمية بإنشاء أول بطاقة لك',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 3.5.w,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          SizedBox(height: 3.h),
          ElevatedButton.icon(
            onPressed: () => context.go('/cards/create'),
            icon: const Icon(Icons.add),
            label: const Text('إنشاء بطاقة جديدة'),
          ),
        ],
      ),
    );
  }
}
