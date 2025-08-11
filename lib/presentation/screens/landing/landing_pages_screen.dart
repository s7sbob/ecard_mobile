import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../utils/helpers.dart';

class LandingPagesScreen extends StatefulWidget {
  const LandingPagesScreen({super.key});

  @override
  State<LandingPagesScreen> createState() => _LandingPagesScreenState();
}

class _LandingPagesScreenState extends State<LandingPagesScreen> {
  String _selectedCategory = 'all';
  
  final Map<String, String> _categories = {
    'all': 'جميع القوالب',
    'business': 'أعمال',
    'personal': 'شخصي',
    'portfolio': 'أعمال فنية',
    'resume': 'سيرة ذاتية',
    'event': 'فعاليات',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('صفحات الهبوط'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showCreatePageDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Category Filter
          Container(
            height: 6.h,
            margin: EdgeInsets.all(4.w),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _categories.entries.map((entry) {
                final isSelected = _selectedCategory == entry.key;
                
                return Container(
                  margin: EdgeInsets.only(left: 2.w),
                  child: FilterChip(
                    label: Text(entry.value),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = entry.key;
                      });
                    },
                    selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                    checkmarkColor: Theme.of(context).colorScheme.primary,
                  ),
                );
              }).toList(),
            ),
          ),

          // Templates Grid
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(4.w),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 4.w,
                mainAxisSpacing: 4.w,
              ),
              itemCount: _getFilteredTemplates().length,
              itemBuilder: (context, index) {
                final template = _getFilteredTemplates()[index];
                return _buildTemplateCard(template);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateCard(Map<String, dynamic> template) {
    return Container(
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
      child: InkWell(
        onTap: () => _showTemplateDetails(template),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Template Preview
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: template['color'].withOpacity(0.1),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            template['icon'],
                            size: 12.w,
                            color: template['color'],
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            template['name'],
                            style: TextStyle(
                              fontSize: 3.5.w,
                              fontWeight: FontWeight.bold,
                              color: template['color'],
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Premium Badge
                    if (template['isPremium'])
                      Positioned(
                        top: 2.w,
                        right: 2.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.w),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'مميز',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 2.w,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Template Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(3.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      template['name'],
                      style: TextStyle(
                        fontSize: 4.w,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    SizedBox(height: 0.5.h),
                    
                    Text(
                      template['description'],
                      style: TextStyle(
                        fontSize: 3.w,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const Spacer(),
                    
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 3.w,
                          color: Colors.orange,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          template['rating'].toString(),
                          style: TextStyle(
                            fontSize: 2.5.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        
                        const Spacer(),
                        
                        Text(
                          template['isPremium'] ? 'مميز' : 'مجاني',
                          style: TextStyle(
                            fontSize: 2.5.w,
                            color: template['isPremium'] ? Colors.orange : Colors.green,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTemplateDetails(Map<String, dynamic> template) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 12.w,
                  height: 1.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              
              SizedBox(height: 3.h),
              
              // Template Header
              Row(
                children: [
                  Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      color: template['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Icon(
                        template['icon'],
                        size: 10.w,
                        color: template['color'],
                      ),
                    ),
                  ),
                  
                  SizedBox(width: 4.w),
                  
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          template['name'],
                          style: TextStyle(
                            fontSize: 5.w,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                        Text(
                          template['category'],
                          style: TextStyle(
                            fontSize: 3.5.w,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        
                        Row(
                          children: [
                            Row(
                              children: List.generate(5, (index) {
                                return Icon(
                                  index < template['rating'] 
                                      ? Icons.star 
                                      : Icons.star_border,
                                  size: 4.w,
                                  color: Colors.orange,
                                );
                              }),
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              '(${template['reviews']} تقييم)',
                              style: TextStyle(
                                fontSize: 3.w,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 4.h),
              
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    // Description
                    Text(
                      'الوصف',
                      style: TextStyle(
                        fontSize: 4.5.w,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      template['fullDescription'],
                      style: TextStyle(
                        fontSize: 3.5.w,
                        height: 1.5,
                      ),
                    ),
                    
                    SizedBox(height: 3.h),
                    
                    // Features
                    Text(
                      'الميزات',
                      style: TextStyle(
                        fontSize: 4.5.w,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    ...template['features'].map<Widget>((feature) {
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
                    
                    // Preview Images
                    Text(
                      'معاينة',
                      style: TextStyle(
                        fontSize: 4.5.w,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    SizedBox(
                      height: 30.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return Container(
                            width: 60.w,
                            margin: EdgeInsets.only(left: 3.w),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image,
                                    size: 15.w,
                                    color: Colors.grey.shade400,
                                  ),
                                  Text(
                                    'معاينة ${index + 1}',
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 3.w,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    
                    SizedBox(height: 6.h),
                  ],
                ),
              ),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        showCustomSnackBar(context, 'تم حفظ القالب في المفضلة');
                      },
                      icon: const Icon(Icons.favorite_border),
                      label: const Text('حفظ'),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _useTemplate(template);
                      },
                      icon: const Icon(Icons.launch),
                      label: Text(template['isPremium'] ? 'ترقية واستخدام' : 'استخدام'),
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

  void _showCreatePageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إنشاء صفحة جديدة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'اسم الصفحة',
                hintText: 'صفحتي الشخصية',
              ),
            ),
            SizedBox(height: 2.h),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'نوع الصفحة'),
              items: const [
                DropdownMenuItem(value: 'personal', child: Text('شخصي')),
                DropdownMenuItem(value: 'business', child: Text('أعمال')),
                DropdownMenuItem(value: 'portfolio', child: Text('أعمال فنية')),
                DropdownMenuItem(value: 'event', child: Text('فعالية')),
              ],
              onChanged: (value) {},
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
              showCustomSnackBar(context, 'تم إنشاء الصفحة بنجاح');
            },
            child: const Text('إنشاء'),
          ),
        ],
      ),
    );
  }

  void _useTemplate(Map<String, dynamic> template) {
    if (template['isPremium']) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('قالب مميز'),
          content: const Text(
            'هذا القالب متاح للمشتركين المميزين فقط. هل تريد ترقية اشتراكك؟'
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('لاحقاً'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                showCustomSnackBar(context, 'سيتم توجيهك لصفحة الاشتراكات');
              },
              child: const Text('ترقية الاشتراك'),
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('جاري إنشاء الصفحة'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              SizedBox(height: 2.h),
              Text('جاري تطبيق قالب "${template['name']}"...'),
            ],
          ),
        ),
      );

      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pop(context);
        showCustomSnackBar(context, 'تم إنشاء صفحتك بنجاح!');
      });
    }
  }

  List<Map<String, dynamic>> _getFilteredTemplates() {
    final allTemplates = [
      {
        'name': 'بطاقة شخصية حديثة',
        'category': 'personal',
        'description': 'تصميم حديث ومتميز للبطاقة الشخصية',
        'fullDescription': 'قالب حديث وعصري مثالي للمحترفين والأفراد الذين يرغبون في عرض معلوماتهم بطريقة أنيقة وجذابة.',
        'features': [
          'تصميم متجاوب على جميع الأجهزة',
          'ألوان قابلة للتخصيص',
          'روابط وسائل التواصل الاجتماعي',
          'معلومات الاتصال التفاعلية',
        ],
        'icon': Icons.person,
        'color': Colors.blue,
        'isPremium': false,
        'rating': 4.8,
        'reviews': 234,
      },
      {
        'name': 'صفحة أعمال احترافية',
        'category': 'business',
        'description': 'قالب احترافي مثالي للشركات والأعمال',
        'fullDescription': 'قالب متطور مصمم خصيصاً للشركات والمؤسسات التي تسعى لعرض خدماتها ومنتجاتها بطريقة احترافية.',
        'features': [
          'عرض الخدمات والمنتجات',
          'معرض الصور',
          'نماذج التواصل',
          'خرائط الموقع',
        ],
        'icon': Icons.business,
        'color': Colors.green,
        'isPremium': true,
        'rating': 4.9,
        'reviews': 189,
      },
      {
        'name': 'معرض الأعمال الفنية',
        'category': 'portfolio',
        'description': 'قالب مثالي لعرض الأعمال الإبداعية',
        'fullDescription': 'قالب رائع للفنانين والمصممين والمبدعين لعرض أعمالهم وإنجازاتهم بطريقة جذابة ومنظمة.',
        'features': [
          'معرض صور عالي الجودة',
          'فئات الأعمال',
          'وصف تفصيلي للمشاريع',
          'زر التحميل',
        ],
        'icon': Icons.palette,
        'color': Colors.purple,
        'isPremium': true,
        'rating': 4.7,
        'reviews': 156,
      },
      {
        'name': 'السيرة الذاتية البسيطة',
        'category': 'resume',
        'description': 'قالب نظيف وبسيط للسيرة الذاتية',
        'fullDescription': 'تصميم أنيق وبسيط يركز على المحتوى، مثالي للباحثين عن عمل والمحترفين.',
        'features': [
          'تنسيق نظيف ومرتب',
          'سهولة في القراءة',
          'أقسام واضحة',
          'قابل للطباعة',
        ],
        'icon': Icons.description,
        'color': Colors.orange,
        'isPremium': false,
        'rating': 4.6,
        'reviews': 298,
      },
      {
        'name': 'صفحة الفعالية',
        'category': 'event',
        'description': 'قالب مخصص للفعاليات والمناسبات',
        'fullDescription': 'قالب متميز للفعاليات والمؤتمرات والورش التدريبية، يحتوي على جميع المعلومات المطلوبة.',
        'features': [
          'تفاصيل الفعالية',
          'جدول البرنامج',
          'معلومات المتحدثين',
          'نموذج التسجيل',
        ],
        'icon': Icons.event,
        'color': Colors.red,
        'isPremium': true,
        'rating': 4.5,
        'reviews': 87,
      },
      {
        'name': 'بطاقة مبدع',
        'category': 'personal',
        'description': 'تصميم إبداعي للشخصيات المبدعة',
        'fullDescription': 'قالب مبتكر وملهم للمبدعين والفنانين الذين يريدون التميز والإبداع في عرض أنفسهم.',
        'features': [
          'تصميم فريد ومبتكر',
          'ألوان جريئة',
          'عناصر تفاعلية',
          'تأثيرات حركية',
        ],
        'icon': Icons.auto_awesome,
        'color': Colors.teal,
        'isPremium': true,
        'rating': 4.8,
        'reviews': 142,
      },
    ];

    if (_selectedCategory == 'all') {
      return allTemplates;
    } else {
      return allTemplates.where((template) => 
        template['category'] == _selectedCategory
      ).toList();
    }
  }
}
