import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      {
        'title': 'إنشاء بطاقة',
        'subtitle': 'بطاقة جديدة',
        'icon': Icons.add_box,
        'color': const Color(0xFF006BE3),
        'route': '/cards/create'
      },
      {
        'title': 'مسح QR',
        'subtitle': 'بطاقة موجودة',
        'icon': Icons.qr_code_scanner,
        'color': const Color(0xFF7EDDB9),
        'route': '/scan'
      },
      {
        'title': 'مشاركة رابط',
        'subtitle': 'بطاقتي',
        'icon': Icons.share,
        'color': const Color(0xFFFACC15),
        'route': '/cards'
      },
      {
        'title': 'إحصائيات',
        'subtitle': 'الأداء',
        'icon': Icons.analytics,
        'color': const Color(0xFF8B5CF6),
        'route': '/analytics'
      },
    ];

    return SizedBox(
      height: 24.w,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: actions.length,
        itemBuilder: (context, index) {
          final action = actions[index];
          
          return GestureDetector(
            onTap: () => context.push(action['route'] as String),
            child: Container(
              width: 22.w,
              margin: EdgeInsets.only(left: index < actions.length - 1 ? 4.w : 0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
                ),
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
                      color: (action['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      action['icon'] as IconData,
                      color: action['color'] as Color,
                      size: 8.w,
                    ),
                  ),
                  
                  SizedBox(height: 2.w),
                  
                  Text(
                    action['title'] as String,
                    style: TextStyle(
                      fontSize: 3.w,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  Text(
                    action['subtitle'] as String,
                    style: TextStyle(
                      fontSize: 2.5.w,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
