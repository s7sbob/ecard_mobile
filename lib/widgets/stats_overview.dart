import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../core/providers/app_provider.dart';
import '../utils/helpers.dart';

class StatsOverview extends StatelessWidget {
  const StatsOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, _) {
        final cards = appProvider.cards;
        final contacts = appProvider.contacts;
        
        final totalViews = cards.fold<int>(0, (sum, card) => sum + card.views);
        final totalShares = cards.fold<int>(0, (sum, card) => sum + card.shares);
        final totalClicks = cards.fold<int>(0, (sum, card) => sum + card.clicks);
        
        final stats = [
          {
            'title': 'البطاقات',
            'value': cards.length.toString(),
            'icon': Icons.credit_card,
            'color': const Color(0xFF006BE3),
            'bgColor': const Color(0xFF006BE3).withOpacity(0.1),
            'change': '+2',
            'changeText': 'هذا الشهر'
          },
          {
            'title': 'المشاهدات',
            'value': formatNumber(totalViews),
            'icon': Icons.visibility,
            'color': const Color(0xFF7EDDB9),
            'bgColor': const Color(0xFF7EDDB9).withOpacity(0.1),
            'change': '+12%',
            'changeText': 'هذا الأسبوع'
          },
          {
            'title': 'المشاركات',
            'value': formatNumber(totalShares),
            'icon': Icons.share,
            'color': const Color(0xFFFACC15),
            'bgColor': const Color(0xFFFACC15).withOpacity(0.1),
            'change': '+8%',
            'changeText': 'هذا الأسبوع'
          },
          {
            'title': 'جهات الاتصال',
            'value': contacts.length.toString(),
            'icon': Icons.people,
            'color': const Color(0xFF8B5CF6),
            'bgColor': const Color(0xFF8B5CF6).withOpacity(0.1),
            'change': '+${contacts.length}',
            'changeText': 'الإجمالي'
          },
        ];

        return Container(
          height: 20.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: stats.length,
            itemBuilder: (context, index) {
              final stat = stats[index];
              
              return Container(
                width: 45.w,
                margin: EdgeInsets.only(left: index < stats.length - 1 ? 4.w : 0),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.all(2.w),
                          decoration: BoxDecoration(
                            color: stat['bgColor'] as Color,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            stat['icon'] as IconData,
                            color: stat['color'] as Color,
                            size: 6.w,
                          ),
                        ),
                        Icon(
                          Icons.trending_up,
                          color: Colors.green.shade600,
                          size: 4.w,
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 2.h),
                    
                    Text(
                      stat['value'] as String,
                      style: TextStyle(
                        fontSize: 6.w,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    
                    SizedBox(height: 0.5.h),
                    
                    Text(
                      stat['title'] as String,
                      style: TextStyle(
                        fontSize: 3.5.w,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    
                    SizedBox(height: 1.h),
                    
                    Row(
                      children: [
                        Text(
                          stat['change'] as String,
                          style: TextStyle(
                            fontSize: 3.w,
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade600,
                          ),
                        ),
                        SizedBox(width: 1.w),
                        Expanded(
                          child: Text(
                            stat['changeText'] as String,
                            style: TextStyle(
                              fontSize: 2.5.w,
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
