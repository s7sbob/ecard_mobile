import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../utils/helpers.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedPlan = 'pro';

  final Map<String, Map<String, dynamic>> _plans = {
    'core': {
      'name': 'مزيون الأصيل',
      'price': 29,
      'period': 'شهرياً',
      'yearlyPrice': 290,
      'color': Colors.blue,
      'features': [
        '5 بطاقات رقمية',
        'تخصيص الألوان',
        'إحصائيات أساسية',
        'مشاركة QR',
        'دعم فني أساسي',
      ],
    },
    'pro': {
      'name': 'مزيون برو',
      'price': 99,
      'period': 'شهرياً',
      'yearlyPrice': 990,
      'color': Colors.purple,
      'features': [
        '20 بطاقة رقمية',
        'تخصيص كامل للتصميم',
        'إحصائيات متقدمة',
        'منشئ السيرة الذاتية',
        'صفحات الهبوط',
        'دعم فني ذو أولوية',
      ],
      'popular': true,
    },
    'pro-plus': {
      'name': 'مزيون برو بلس',
      'price': 199,
      'period': 'شهرياً',
      'yearlyPrice': 1990,
      'color': Colors.orange,
      'features': [
        'بطاقات غير محدودة',
        'تخصيص متقدم',
        'تحليلات شاملة',
        'API متقدم',
        'تطبيق موبايل مخصص',
        'دعم فني مخصص',
      ],
    },
    'business': {
      'name': 'مزيون المؤسسي',
      'price': 499,
      'period': 'شهرياً',
      'yearlyPrice': 4990,
      'color': Colors.green,
      'features': [
        'حلول مؤسسية',
        'فرق متعددة',
        'إدارة مركزية',
        'تقارير متقدمة',
        'تكامل مع الأنظمة',
        'مدير حساب مخصص',
      ],
    },
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الاشتراكات والمدفوعات'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'الاشتراكات'),
            Tab(text: 'سجل المدفوعات'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSubscriptionsTab(),
          _buildPaymentHistoryTab(),
        ],
      ),
    );
  }

  Widget _buildSubscriptionsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Current Plan Status
          _buildCurrentPlanCard(),

          SizedBox(height: 4.h),

          // Billing Toggle
          _buildBillingToggle(),

          SizedBox(height: 4.h),

          // Plans Grid
          Text(
            'اختر خطتك',
            style: TextStyle(
              fontSize: 5.w,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 2.h),

          ...(_plans.entries.map((entry) {
            return _buildPlanCard(entry.key, entry.value);
          })),

          SizedBox(height: 4.h),

          // Features Comparison
          _buildFeaturesComparison(),
        ],
      ),
    );
  }

  Widget _buildCurrentPlanCard() {
    return Container(
      width: double.infinity,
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
                Icons.diamond,
                color: Colors.white,
                size: 6.w,
              ),
              SizedBox(width: 3.w),
              Text(
                'الخطة الحالية',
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
            'مجاني',
            style: TextStyle(
              color: Colors.white,
              fontSize: 6.w,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            'تنتهي في: لا تنتهي',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 3.5.w,
            ),
          ),

          SizedBox(height: 3.h),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    // عرض تفاصيل الاستخدام
                    showCustomSnackBar(context, 'تفاصيل الاستخدام قيد التطوير');
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white),
                  ),
                  child: const Text('تفاصيل الاستخدام'),
                ),
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // ترقية الاشتراك
                    _showUpgradeDialog();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
                  child: const Text('ترقية'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBillingToggle() {
    return Container(
      padding: EdgeInsets.all(1.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                'شهرياً',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 4.w,
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              child: Column(
                children: [
                  Text(
                    'سنوياً',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 4.w,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.w),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'وفّر 20%',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 2.w,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(String planId, Map<String, dynamic> plan) {
    final isSelected = _selectedPlan == planId;
    final isPopular = plan['popular'] == true;

    return Container(
      margin: EdgeInsets.only(bottom: 4.w),
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected 
                    ? plan['color'] 
                    : Colors.grey.shade200,
                width: isSelected ? 2 : 1,
              ),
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
                  children: [
                    Radio<String>(
                      value: planId,
                      groupValue: _selectedPlan,
                      onChanged: (value) {
                        setState(() {
                          _selectedPlan = value!;
                        });
                      },
                      activeColor: plan['color'],
                    ),
                    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan['name'],
                            style: TextStyle(
                              fontSize: 4.5.w,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          
                          Row(
                            children: [
                              Text(
                                '${plan['price']} ريال',
                                style: TextStyle(
                                  fontSize: 5.w,
                                  fontWeight: FontWeight.bold,
                                  color: plan['color'],
                                ),
                              ),
                              Text(
                                '/${plan['period']}',
                                style: TextStyle(
                                  fontSize: 3.w,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 3.h),

                // Features List
                ...plan['features'].map<Widget>((feature) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 1.h),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 4.w,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            feature,
                            style: TextStyle(fontSize: 3.5.w),
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                SizedBox(height: 3.h),

                if (isSelected)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _processPurchase(planId),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: plan['color'],
                      ),
                      child: const Text('ترقية الآن'),
                    ),
                  ),
              ],
            ),
          ),

          // Popular Badge
          if (isPopular)
            Positioned(
              top: 0,
              right: 4.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.w),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Text(
                  'الأكثر شعبية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 3.w,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFeaturesComparison() {
    return ExpansionTile(
      title: Text(
        'مقارنة مفصلة للميزات',
        style: TextStyle(
          fontSize: 4.5.w,
          fontWeight: FontWeight.bold,
        ),
      ),
      children: [
        Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            children: [
              _buildComparisonRow('عدد البطاقات', ['5', '20', 'غير محدود', 'غير محدود']),
              _buildComparisonRow('تخصيص التصميم', ['أساسي', 'متقدم', 'كامل', 'مؤسسي']),
              _buildComparisonRow('الإحصائيات', ['✓', '✓', '✓', '✓']),
              _buildComparisonRow('منشئ السيرة', ['✗', '✓', '✓', '✓']),
              _buildComparisonRow('صفحات الهبوط', ['✗', '✓', '✓', '✓']),
              _buildComparisonRow('الدعم الفني', ['عادي', 'أولوية', 'مخصص', 'مدير حساب']),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildComparisonRow(String feature, List<String> values) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              feature,
              style: TextStyle(
                fontSize: 3.5.w,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ...values.asMap().entries.map((entry) {
            return Expanded(
              child: Text(
                entry.value,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 3.w,
                  color: entry.value == '✓' ? Colors.green : 
                         entry.value == '✗' ? Colors.red : null,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPaymentHistoryTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        children: [
          // Summary Card
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.blue.shade100),
            ),
            child: Column(
              children: [
                Text(
                  'إجمالي المدفوعات',
                  style: TextStyle(
                    fontSize: 4.w,
                    color: Colors.grey.shade600,
                  ),
                ),
                Text(
                  '0 ريال',
                  style: TextStyle(
                    fontSize: 8.w,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade700,
                  ),
                ),
                Text(
                  'منذ بداية الاشتراك',
                  style: TextStyle(
                    fontSize: 3.w,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 4.h),

          // Payment History List
          _buildEmptyPaymentHistory(),
        ],
      ),
    );
  }

  Widget _buildEmptyPaymentHistory() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long,
            size: 15.w,
            color: Colors.grey.shade400,
          ),
          SizedBox(height: 2.h),
          Text(
            'لا توجد مدفوعات',
            style: TextStyle(
              fontSize: 4.5.w,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            'ستظهر هنا جميع مدفوعاتك السابقة',
            style: TextStyle(
              fontSize: 3.5.w,
              color: Colors.grey.shade500,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
          OutlinedButton.icon(
            onPressed: () => _tabController.animateTo(0),
            icon: const Icon(Icons.upgrade),
            label: const Text('ترقية الاشتراك'),
          ),
        ],
      ),
    );
  }

  void _showUpgradeDialog() {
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
                'ترقية الاشتراك',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              SizedBox(height: 2.h),
              
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    Text(
                      'احصل على المزيد من الميزات مع الاشتراك المدفوع:',
                      style: TextStyle(fontSize: 3.5.w),
                    ),
                    
                    SizedBox(height: 3.h),
                    
                    // Quick Benefits
                    ...['بطاقات غير محدودة', 'تحليلات متقدمة', 'دعم فني أولوية', 'تخصيص كامل']
                        .map((benefit) => Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: Row(
                        children: [
                          Icon(Icons.star, color: Colors.orange, size: 4.w),
                          SizedBox(width: 2.w),
                          Text(benefit, style: TextStyle(fontSize: 3.5.w)),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('لاحقاً'),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _tabController.animateTo(0);
                      },
                      child: const Text('اختر الخطة'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _processPurchase(String planId) {
    final plan = _plans[planId]!;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تأكيد الاشتراك'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('هل تريد الاشتراك في خطة "${plan['name']}"؟'),
            SizedBox(height: 2.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('السعر الشهري:'),
                  Text(
                    '${plan['price']} ريال',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showPaymentMethods(planId);
            },
            child: const Text('متابعة الدفع'),
          ),
        ],
      ),
    );
  }

  void _showPaymentMethods(String planId) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'طرق الدفع',
              style: TextStyle(
                fontSize: 5.w,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 3.h),
            
            // Payment Methods
            ...[
              {'name': 'مدى', 'icon': Icons.credit_card, 'color': Colors.green},
              {'name': 'فيزا/ماستركارد', 'icon': Icons.credit_card, 'color': Colors.blue},
              {'name': 'Apple Pay', 'icon': Icons.apple, 'color': Colors.black},
              {'name': 'STC Pay', 'icon': Icons.phone_android, 'color': Colors.purple},
            ].map((method) => ListTile(
              leading: Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: (method['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  method['icon'] as IconData,
                  color: method['color'] as Color,
                ),
              ),
              title: Text(method['name'] as String),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                _processPayment(planId, method['name'] as String);
              },
            )),
          ],
        ),
      ),
    );
  }

  void _processPayment(String planId, String paymentMethod) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            SizedBox(height: 2.h),
            Text('جاري معالجة الدفع...'),
            SizedBox(height: 1.h),
            Text(
              'الرجاء عدم إغلاق التطبيق',
              style: TextStyle(
                fontSize: 3.w,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );

    // محاكاة عملية الدفع
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pop(context);
      
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('نجح الدفع!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 15.w,
              ),
              SizedBox(height: 2.h),
              Text('تم تفعيل اشتراكك بنجاح'),
              SizedBox(height: 1.h),
              Text(
                'ستحصل على رسالة تأكيد عبر البريد الإلكتروني',
                style: TextStyle(
                  fontSize: 3.w,
                  color: Colors.grey.shade600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context); // العودة للصفحة الرئيسية
              },
              child: const Text('ممتاز!'),
            ),
          ],
        ),
      );
    });
  }
}
