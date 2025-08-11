import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../utils/helpers.dart';

class RecentActivity extends StatelessWidget {
  const RecentActivity({super.key});

  @override
  Widget build(BuildContext context) {
    final activities = [
      {
        'type': 'view',
        'title': 'مشاهدة جديدة',
        'description': 'تمت مشاهدة بطاقة "أحمد محمد"',
        'time': 'منذ 5 دقائق',
        'icon': Icons.visibility,
        'color': const Color(0xFF006BE3),
      },
      {
        'type': 'share',
        'title': 'مشاركة البطاقة',
        'description': 'تم مشاركة بطاقة "أحمد محمد" عبر WhatsApp',
        'time': 'منذ 15 دقيقة',
        'icon': Icons.share,
        'color': const Color(0xFF7EDDB9),
      },
      {
        'type': 'contact',
        'title': 'جهة اتصال جديدة',
        'description': 'تم حفظ معلومات الاتصال',
        'time': 'منذ ساعة',
        'icon': Icons.person_add,
        'color': const Color(0xFF8B5CF6),
      },
      {
        'type': 'qr',
        'title': 'مسح QR',
        'description': 'تم مسح رمز QR للبطاقة',
        'time': 'منذ ساعتين',
        'icon': Icons.qr_code,
        'color': const Color(0xFFFACC15),
      },
    ];

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'النشاط الأخير',
            style: TextStyle(
              fontSize: 4.5.w,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          
          SizedBox(height: 3.h),
          
          ...activities.map((activity) => _buildActivityItem(context, activity)),
        ],
      ),
    );
  }

  Widget _buildActivityItem(BuildContext context, Map<String, dynamic> activity) {
    return Container(
      margin: EdgeInsets.only(bottom: 3.h),
      child: Row(
        children: [
          // Icon
          Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              color: (activity['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              activity['icon'] as IconData,
              color: activity['color'] as Color,
              size: 6.w,
            ),
          ),
          
          SizedBox(width: 3.w),
          
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['title'] as String,
                  style: TextStyle(
                    fontSize: 3.5.w,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                
                SizedBox(height: 0.5.h),
                
                Text(
                  activity['description'] as String,
                  style: TextStyle(
                    fontSize: 3.w,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                
                SizedBox(height: 0.5.h),
                
                Text(
                  activity['time'] as String,
                  style: TextStyle(
                    fontSize: 2.5.w,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
