import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../core/providers/app_provider.dart';
import '../../../utils/helpers.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _selectedPeriod = 'week';
  String _selectedMetric = 'views';

  final Map<String, String> _periods = {
    'week': 'هذا الأسبوع',
    'month': 'هذا الشهر',
    'quarter': '3 أشهر',
    'year': 'هذا العام',
  };

  final Map<String, String> _metrics = {
    'views': 'المشاهدات',
    'shares': 'المشاركات',
    'clicks': 'النقرات',
    'contacts': 'جهات الاتصال',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('التحليلات'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                _selectedPeriod = value;
              });
            },
            itemBuilder: (context) => _periods.entries.map((entry) {
              return PopupMenuItem(
                value: entry.key,
                child: Text(entry.value),
              );
            }).toList(),
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, _) {
          final cards = appProvider.cards;
          final contacts = appProvider.contacts;

          return SingleChildScrollView(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Period Selector
                Row(
                  children: [
                    Text(
                      'الفترة الزمنية:',
                      style: TextStyle(
                        fontSize: 4.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.w),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _periods[_selectedPeriod]!,
                        style: TextStyle(
                          fontSize: 3.5.w,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 4.h),

                // Overview Stats
                _buildOverviewStats(cards, contacts),

                SizedBox(height: 4.h),

                // Charts Section
                _buildChartsSection(cards),

                SizedBox(height: 4.h),

                // Top Performing Cards
                _buildTopCards(cards),

                SizedBox(height: 4.h),

                // Recent Activity
                _buildRecentActivity(),

                SizedBox(height: 4.h),

                // Growth Insights
                _buildGrowthInsights(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOverviewStats(List cards, List contacts) {
    final totalViews = cards.fold<int>(0, (sum, card) => (sum + card.views) as int);
    final totalShares = cards.fold<int>(0, (sum, card) => (sum + card.shares) as int);
    final totalClicks = cards.fold<int>(0, (sum, card) => (sum + card.clicks) as int);
    final activeCards = cards.where((card) => card.isActive).length;

    final stats = [
      {
        'title': 'إجمالي المشاهدات',
        'value': formatNumber(totalViews),
        'change': '+12%',
        'icon': Icons.visibility,
        'color': const Color(0xFF2196F3),
      },
      {
        'title': 'إجمالي المشاركات',
        'value': formatNumber(totalShares),
        'change': '+8%',
        'icon': Icons.share,
        'color': const Color(0xFF4CAF50),
      },
      {
        'title': 'إجمالي النقرات',
        'value': formatNumber(totalClicks),
        'change': '+15%',
        'icon': Icons.touch_app,
        'color': const Color(0xFFFF9800),
      },
      {
        'title': 'البطاقات النشطة',
        'value': activeCards.toString(),
        'change': '+2',
        'icon': Icons.credit_card,
        'color': const Color(0xFF9C27B0),
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.2,
        crossAxisSpacing: 4.w,
        mainAxisSpacing: 3.h,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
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
                      color: (stat['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      stat['icon'] as IconData,
                      color: stat['color'] as Color,
                      size: 5.w,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.w),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      stat['change'] as String,
                      style: TextStyle(
                        fontSize: 2.5.w,
                        fontWeight: FontWeight.w600,
                        color: Colors.green.shade600,
                      ),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 2.h),
              
              Text(
                stat['value'] as String,
                style: TextStyle(
                  fontSize: 6.w,
                  fontWeight: FontWeight.bold,
                  color: stat['color'] as Color,
                ),
              ),
              
              Text(
                stat['title'] as String,
                style: TextStyle(
                  fontSize: 3.w,
                  color: Colors.grey.shade600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChartsSection(List cards) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الاتجاهات',
              style: TextStyle(
                fontSize: 5.w,
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                value: _selectedMetric,
                underline: const SizedBox(),
                items: _metrics.entries.map((entry) {
                  return DropdownMenuItem(
                    value: entry.key,
                    child: Text(entry.value),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedMetric = value!;
                  });
                },
              ),
            ),
          ],
        ),

        SizedBox(height: 3.h),

        Container(
          height: 40.h,
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                _metrics[_selectedMetric]! + ' - ' + _periods[_selectedPeriod]!,
                style: TextStyle(
                  fontSize: 4.w,
                  fontWeight: FontWeight.w600,
                ),
              ),
              
              SizedBox(height: 2.h),
              
              Expanded(
                child: LineChart(
                  _buildLineChartData(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  LineChartData _buildLineChartData() {
    // Sample data - في التطبيق الحقيقي ستأتي من API
    final spots = List.generate(7, (index) {
      return FlSpot(index.toDouble(), (index * 10 + 20).toDouble());
    });

    return LineChartData(
      gridData: const FlGridData(show: true),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 40,
            getTitlesWidget: (value, meta) {
              return Text(
                formatNumber(value.toInt()),
                style: TextStyle(fontSize: 2.5.w),
              );
            },
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, meta) {
              final days = ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'];
              if (value.toInt() < days.length) {
                return Text(
                  days[value.toInt()],
                  style: TextStyle(fontSize: 2.5.w),
                );
              }
              return const Text('');
            },
          ),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          color: Theme.of(context).colorScheme.primary,
          barWidth: 3,
          belowBarData: BarAreaData(
            show: true,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          ),
          dotData: const FlDotData(show: true),
        ),
      ],
    );
  }

  Widget _buildTopCards(List cards) {
    // Sort cards by views (or selected metric)
    final sortedCards = List.from(cards);
    sortedCards.sort((a, b) {
      switch (_selectedMetric) {
        case 'shares':
          return b.shares.compareTo(a.shares);
        case 'clicks':
          return b.clicks.compareTo(a.clicks);
        default:
          return b.views.compareTo(a.views);
      }
    });

    final topCards = sortedCards.take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'أفضل البطاقات أداءً',
          style: TextStyle(
            fontSize: 5.w,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 2.h),

        if (topCards.isEmpty)
          Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                'لا توجد بيانات لعرضها',
                style: TextStyle(
                  fontSize: 4.w,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          )
        else
          ...topCards.asMap().entries.map((entry) {
            final index = entry.key;
            final card = entry.value;
            
            return Container(
              margin: EdgeInsets.only(bottom: 2.h),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Rank
                  Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: BoxDecoration(
                      color: _getRankColor(index),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 3.5.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 4.w),

                  // Card Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          card.name,
                          style: TextStyle(
                            fontSize: 4.w,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          card.title,
                          style: TextStyle(
                            fontSize: 3.w,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Metric Value
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _getMetricValue(card),
                        style: TextStyle(
                          fontSize: 4.w,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      Text(
                        _metrics[_selectedMetric]!,
                        style: TextStyle(
                          fontSize: 2.5.w,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      {
        'title': 'مشاهدة جديدة',
        'description': 'تمت مشاهدة بطاقة "أحمد محمد"',
        'time': 'منذ 5 دقائق',
        'icon': Icons.visibility,
        'color': Colors.blue,
      },
      {
        'title': 'مشاركة البطاقة',
        'description': 'تم مشاركة بطاقة "سارة أحمد" عبر WhatsApp',
        'time': 'منذ 15 دقيقة',
        'icon': Icons.share,
        'color': Colors.green,
      },
      {
        'title': 'جهة اتصال جديدة',
        'description': 'تم حفظ معلومات محمد علي',
        'time': 'منذ ساعة',
        'icon': Icons.person_add,
        'color': Colors.purple,
      },
      {
        'title': 'نقرة على رابط',
        'description': 'تم النقر على رقم الهاتف',
        'time': 'منذ ساعتين',
        'icon': Icons.touch_app,
        'color': Colors.orange,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'النشاط الأخير',
          style: TextStyle(
            fontSize: 5.w,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 2.h),

        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: activities.map((activity) {
              return Container(
                margin: EdgeInsets.only(bottom: 3.h),
                child: Row(
                  children: [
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

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity['title'] as String,
                            style: TextStyle(
                              fontSize: 3.5.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            activity['description'] as String,
                            style: TextStyle(
                              fontSize: 3.w,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          Text(
                            activity['time'] as String,
                            style: TextStyle(
                              fontSize: 2.5.w,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildGrowthInsights() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'رؤى النمو',
          style: TextStyle(
            fontSize: 5.w,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 2.h),

        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.primary.withOpacity(0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.trending_up,
                    color: Colors.white,
                    size: 6.w,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'نمو ممتاز!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 4.5.w,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 2.h),

              Text(
                'زادت مشاهدات بطاقاتك بنسبة 25% هذا الأسبوع مقارنة بالأسبوع الماضي.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 3.5.w,
                ),
              ),

              SizedBox(height: 2.h),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(
                            '+25%',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 5.w,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'مشاهدات',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 3.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 3.w),

                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(
                            '+12%',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 5.w,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'مشاركات',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 3.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _getRankColor(int index) {
    switch (index) {
      case 0: return const Color(0xFFFFD700); // Gold
      case 1: return const Color(0xFFC0C0C0); // Silver
      case 2: return const Color(0xFFCD7F32); // Bronze
      default: return Colors.grey;
    }
  }

  String _getMetricValue(dynamic card) {
    switch (_selectedMetric) {
      case 'shares':
        return formatNumber(card.shares);
      case 'clicks':
        return formatNumber(card.clicks);
      default:
        return formatNumber(card.views);
    }
  }
}
