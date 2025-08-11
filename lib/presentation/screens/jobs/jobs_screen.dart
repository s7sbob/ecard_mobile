import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/helpers.dart';

class JobsScreen extends StatefulWidget {
  const JobsScreen({super.key});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  String _selectedCategory = 'all';
  String _selectedLocation = 'all';
  String _selectedType = 'all';
  String _searchTerm = '';

  final Map<String, String> _categories = {
    'all': 'جميع التخصصات',
    'tech': 'تقنية المعلومات',
    'marketing': 'التسويق',
    'sales': 'المبيعات',
    'design': 'التصميم',
    'finance': 'المالية',
    'hr': 'الموارد البشرية',
    'medical': 'طبية',
    'engineering': 'هندسة',
    'education': 'تعليم',
  };

  final Map<String, String> _locations = {
    'all': 'جميع المدن',
    'riyadh': 'الرياض',
    'jeddah': 'جدة',
    'dammam': 'الدمام',
    'mecca': 'مكة',
    'medina': 'المدينة',
    'remote': 'عن بُعد',
  };

  final Map<String, String> _jobTypes = {
    'all': 'جميع الأنواع',
    'fulltime': 'دوام كامل',
    'parttime': 'دوام جزئي',
    'contract': 'عقد مؤقت',
    'freelance': 'عمل حر',
    'internship': 'تدريب',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الوظائف'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            margin: EdgeInsets.all(4.w),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchTerm = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'البحث عن وظائف...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
            ),
          ),

          // Quick Filters
          Container(
            height: 6.h,
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildQuickFilter('عن بُعد', Icons.home, Colors.green),
                _buildQuickFilter('دوام كامل', Icons.work, Colors.blue),
                _buildQuickFilter('تقنية', Icons.computer, Colors.purple),
                _buildQuickFilter('تصميم', Icons.palette, Colors.orange),
                _buildQuickFilter('تسويق', Icons.campaign, Colors.red),
              ],
            ),
          ),

          SizedBox(height: 2.h),

          // Jobs List
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              itemCount: _getFilteredJobs().length,
              itemBuilder: (context, index) {
                final job = _getFilteredJobs()[index];
                return _buildJobCard(job);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickFilter(String label, IconData icon, Color color) {
    return Container(
      margin: EdgeInsets.only(left: 3.w),
      child: FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 4.w, color: color),
            SizedBox(width: 1.w),
            Text(label),
          ],
        ),
        onSelected: (selected) {
          // تطبيق الفلتر السريع
          showCustomSnackBar(context, 'تم تطبيق فلتر: $label');
        },
      ),
    );
  }

  Widget _buildJobCard(Map<String, dynamic> job) {
    return Container(
      margin: EdgeInsets.only(bottom: 4.w),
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
        onTap: () => _showJobDetails(job),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Job Header
              Row(
                children: [
                  // Company Logo
                  Container(
                    width: 15.w,
                    height: 15.w,
                    decoration: BoxDecoration(
                      color: job['companyColor'],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        job['company'][0],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 6.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 4.w),

                  // Job Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job['title'],
                          style: TextStyle(
                            fontSize: 4.5.w,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          job['company'],
                          style: TextStyle(
                            fontSize: 3.5.w,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 3.w,
                              color: Colors.grey.shade500,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              job['location'],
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

                  // Bookmark
                  IconButton(
                    onPressed: () {
                      showCustomSnackBar(context, 'تم حفظ الوظيفة');
                    },
                    icon: Icon(
                      Icons.bookmark_border,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 3.h),

              // Job Details
              Wrap(
                spacing: 2.w,
                runSpacing: 1.h,
                children: [
                  _buildJobTag(job['type'], Icons.work_outline, Colors.blue),
                  _buildJobTag(job['category'], Icons.category, Colors.green),
                  if (job['salary'] != null)
                    _buildJobTag(job['salary'], Icons.monetization_on, Colors.orange),
                ],
              ),

              SizedBox(height: 2.h),

              // Job Description Preview
              Text(
                job['description'],
                style: TextStyle(
                  fontSize: 3.5.w,
                  color: Colors.grey.shade700,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: 2.h),

              // Job Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'منذ ${job['postedDays']} أيام',
                    style: TextStyle(
                      fontSize: 3.w,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: () => _applyForJob(job),
                        child: const Text('تقديم'),
                      ),
                      SizedBox(width: 2.w),
                      ElevatedButton(
                        onPressed: () => _showJobDetails(job),
                        child: const Text('التفاصيل'),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildJobTag(String text, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 3.w, color: color),
          SizedBox(width: 1.w),
          Text(
            text,
            style: TextStyle(
              fontSize: 2.5.w,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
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

              Text(
                'تصفية الوظائف',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 3.h),

              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    // Category Filter
                    _buildFilterSection(
                      'التخصص',
                      _categories,
                      _selectedCategory,
                      (value) => setState(() => _selectedCategory = value!),
                    ),

                    SizedBox(height: 3.h),

                    // Location Filter
                    _buildFilterSection(
                      'الموقع',
                      _locations,
                      _selectedLocation,
                      (value) => setState(() => _selectedLocation = value!),
                    ),

                    SizedBox(height: 3.h),

                    // Job Type Filter
                    _buildFilterSection(
                      'نوع الوظيفة',
                      _jobTypes,
                      _selectedType,
                      (value) => setState(() => _selectedType = value!),
                    ),

                    SizedBox(height: 4.h),

                    // Apply Filter Button
                    SizedBox(
                      width: double.infinity,
                      height: 7.h,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          showCustomSnackBar(context, 'تم تطبيق الفلاتر');
                        },
                        child: const Text('تطبيق الفلاتر'),
                      ),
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

  Widget _buildFilterSection(
    String title,
    Map<String, String> options,
    String selectedValue,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 4.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        DropdownButtonFormField<String>(
          value: selectedValue,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: options.entries.map((entry) {
            return DropdownMenuItem(
              value: entry.key,
              child: Text(entry.value),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  void _showJobDetails(Map<String, dynamic> job) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        maxChildSize: 0.95,
        minChildSize: 0.6,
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

              // Job Header
              Row(
                children: [
                  Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      color: job['companyColor'],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        job['company'][0],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 4.w),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job['title'],
                          style: TextStyle(
                            fontSize: 5.w,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          job['company'],
                          style: TextStyle(
                            fontSize: 4.w,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 4.w,
                              color: Colors.grey.shade500,
                            ),
                            Text(
                              job['location'],
                              style: TextStyle(
                                fontSize: 3.5.w,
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
                    // Job Description
                    Text(
                      'وصف الوظيفة',
                      style: TextStyle(
                        fontSize: 4.5.w,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      job['fullDescription'] ?? job['description'],
                      style: TextStyle(
                        fontSize: 3.5.w,
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: 3.h),

                    // Requirements
                    Text(
                      'المتطلبات',
                      style: TextStyle(
                        fontSize: 4.5.w,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    ...((job['requirements'] as List?) ?? []).map((req) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 1.h),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.only(top: 1.w),
                              width: 1.w,
                              height: 1.w,
                              decoration: const BoxDecoration(
                                color: Colors.grey,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 2.w),
                            Expanded(
                              child: Text(
                                req,
                                style: TextStyle(fontSize: 3.5.w),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    SizedBox(height: 3.h),

                    // Benefits
                    if (job['benefits'] != null) ...[
                      Text(
                        'المزايا',
                        style: TextStyle(
                          fontSize: 4.5.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      ...((job['benefits'] as List?) ?? []).map((benefit) {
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
                                  benefit,
                                  style: TextStyle(fontSize: 3.5.w),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],

                    SizedBox(height: 6.h),
                  ],
                ),
              ),

              // Apply Button
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        showCustomSnackBar(context, 'تم حفظ الوظيفة');
                      },
                      icon: const Icon(Icons.bookmark),
                      label: const Text('حفظ'),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _applyForJob(job);
                      },
                      icon: const Icon(Icons.send),
                      label: const Text('تقديم الآن'),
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

  void _applyForJob(Map<String, dynamic> job) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تقديم على الوظيفة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('هل تريد التقديم على وظيفة "${job['title']}"؟'),
            SizedBox(height: 2.h),
            Text(
              'سيتم توجيهك لإرسال سيرتك الذاتية',
              style: TextStyle(
                fontSize: 3.w,
                color: Colors.grey.shade600,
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
              showCustomSnackBar(context, 'تم إرسال طلب التقديم بنجاح');
            },
            child: const Text('تقديم'),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredJobs() {
    // Sample job data - في التطبيق الحقيقي ستأتي من API
    final allJobs = [
      {
        'title': 'مطور Flutter',
        'company': 'شركة التقنيات المتقدمة',
        'location': 'الرياض',
        'type': 'دوام كامل',
        'category': 'تقنية المعلومات',
        'salary': '8000 - 12000 ريال',
        'description': 'نبحث عن مطور Flutter محترف للانضمام لفريقنا...',
        'fullDescription': 'نبحث عن مطور Flutter محترف ومبدع للانضمام إلى فريقنا التقني المتميز. ستكون مسؤولاً عن تطوير تطبيقات الهاتف المحمول باستخدام Flutter وDart.',
        'postedDays': 2,
        'companyColor': Colors.blue,
        'requirements': [
          'خبرة 3+ سنوات في تطوير Flutter',
          'إتقان لغة Dart',
          'خبرة في State Management',
          'معرفة بـ RESTful APIs',
        ],
        'benefits': [
          'راتب تنافسي',
          'تأمين طبي شامل',
          'إجازات مدفوعة',
          'بيئة عمل مرنة',
        ],
      },
      {
        'title': 'مصمم UI/UX',
        'company': 'ستوديو الإبداع',
        'location': 'جدة',
        'type': 'دوام جزئي',
        'category': 'تصميم',
        'description': 'مطلوب مصمم واجهات مستخدم مبدع...',
        'fullDescription': 'نبحث عن مصمم UI/UX مبدع لتصميم واجهات تطبيقات جميلة وسهلة الاستخدام.',
        'postedDays': 1,
        'companyColor': Colors.purple,
        'requirements': [
          'خبرة في Figma و Adobe XD',
          'فهم قوي لـ User Experience',
          'خبرة في تصميم التطبيقات',
        ],
      },
      {
        'title': 'مسوق رقمي',
        'company': 'وكالة التسويق الذكي',
        'location': 'عن بُعد',
        'type': 'عقد مؤقت',
        'category': 'تسويق',
        'description': 'مطلوب مسوق رقمي خبير في وسائل التواصل...',
        'fullDescription': 'نبحث عن مسوق رقمي محترف لإدارة حملاتنا التسويقية على منصات التواصل الاجتماعي.',
        'postedDays': 5,
        'companyColor': Colors.green,
        'requirements': [
          'خبرة في Google Ads و Facebook Ads',
          'معرفة بـ SEO و SEM',
          'خبرة في Analytics',
        ],
      },
      {
        'title': 'محاسب مالي',
        'company': 'شركة الاستثمارات الخليجية',
        'location': 'الدمام',
        'type': 'دوام كامل',
        'category': 'مالية',
        'salary': '6000 - 9000 ريال',
        'description': 'مطلوب محاسب مالي للعمل في قسم المحاسبة...',
        'fullDescription': 'نبحث عن محاسب مالي محترف للعمل في قسم المحاسبة وإعداد التقارير المالية.',
        'postedDays': 3,
        'companyColor': Colors.orange,
        'requirements': [
          'شهادة في المحاسبة',
          'خبرة في البرامج المحاسبية',
          'معرفة بالمعايير المحاسبية',
        ],
      },
    ];

    // تطبيق الفلاتر
    return allJobs.where((job) {
      final matchesSearch = _searchTerm.isEmpty ||
          job['title'].toLowerCase().contains(_searchTerm.toLowerCase()) ||
          job['company'].toLowerCase().contains(_searchTerm.toLowerCase());

      final matchesCategory = _selectedCategory == 'all' ||
          job['category'] == _categories[_selectedCategory];

      final matchesLocation = _selectedLocation == 'all' ||
          job['location'] == _locations[_selectedLocation];

      final matchesType = _selectedType == 'all' ||
          job['type'] == _jobTypes[_selectedType];

      return matchesSearch && matchesCategory && matchesLocation && matchesType;
    }).toList();
  }
}

extension on Object? {
  toLowerCase() {}
}
