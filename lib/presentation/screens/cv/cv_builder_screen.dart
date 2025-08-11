import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/auth_provider.dart';
import '../../../utils/helpers.dart';

class CVBuilderScreen extends StatefulWidget {
  const CVBuilderScreen({super.key});

  @override
  State<CVBuilderScreen> createState() => _CVBuilderScreenState();
}

class _CVBuilderScreenState extends State<CVBuilderScreen> {
  int _currentStep = 0;
  final _pageController = PageController();

  // CV Data
  final Map<String, dynamic> _cvData = {
    'personalInfo': {
      'name': '',
      'email': '',
      'phone': '',
      'address': '',
      'summary': '',
    },
    'experience': <Map<String, dynamic>>[],
    'education': <Map<String, dynamic>>[],
    'skills': <String>[],
    'languages': <Map<String, dynamic>>[],
    'certifications': <Map<String, dynamic>>[],
  };

  final List<String> _steps = [
    'المعلومات الشخصية',
    'الخبرات العملية',
    'التعليم',
    'المهارات',
    'اللغات',
    'الشهادات',
    'المراجعة والإنهاء',
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final user = authProvider.user;
    
    if (user != null) {
      setState(() {
        _cvData['personalInfo']['name'] = user.name;
        _cvData['personalInfo']['email'] = user.email;
        _cvData['personalInfo']['phone'] = user.phone ?? '';
      });
    }
  }

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() {
        _currentStep++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('منشئ السيرة الذاتية'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Progress Indicator
          Container(
            padding: EdgeInsets.all(4.w),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'الخطوة ${_currentStep + 1} من ${_steps.length}',
                      style: TextStyle(
                        fontSize: 3.5.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${((_currentStep + 1) / _steps.length * 100).round()}%',
                      style: TextStyle(
                        fontSize: 3.5.w,
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                LinearProgressIndicator(
                  value: (_currentStep + 1) / _steps.length,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).colorScheme.primary,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  _steps[_currentStep],
                  style: TextStyle(
                    fontSize: 4.w,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentStep = index;
                });
              },
              children: [
                _buildPersonalInfoStep(),
                _buildExperienceStep(),
                _buildEducationStep(),
                _buildSkillsStep(),
                _buildLanguagesStep(),
                _buildCertificationsStep(),
                _buildReviewStep(),
              ],
            ),
          ),

          // Navigation Buttons
          Container(
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _prevStep,
                      child: const Text('السابق'),
                    ),
                  ),
                
                if (_currentStep > 0) SizedBox(width: 4.w),
                
                Expanded(
                  child: ElevatedButton(
                    onPressed: _currentStep < _steps.length - 1 ? _nextStep : _generateCV,
                    child: Text(
                      _currentStep < _steps.length - 1 ? 'التالي' : 'إنشاء السيرة',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoStep() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionCard(
            'المعلومات الأساسية',
            Icons.person,
            Column(
              children: [
                TextFormField(
                  initialValue: _cvData['personalInfo']['name'],
                  decoration: const InputDecoration(
                    labelText: 'الاسم الكامل *',
                    prefixIcon: Icon(Icons.person),
                  ),
                  onChanged: (value) => _cvData['personalInfo']['name'] = value,
                ),
                SizedBox(height: 3.h),
                TextFormField(
                  initialValue: _cvData['personalInfo']['email'],
                  decoration: const InputDecoration(
                    labelText: 'البريد الإلكتروني *',
                    prefixIcon: Icon(Icons.email),
                  ),
                  onChanged: (value) => _cvData['personalInfo']['email'] = value,
                ),
                SizedBox(height: 3.h),
                TextFormField(
                  initialValue: _cvData['personalInfo']['phone'],
                  decoration: const InputDecoration(
                    labelText: 'رقم الهاتف *',
                    prefixIcon: Icon(Icons.phone),
                  ),
                  onChanged: (value) => _cvData['personalInfo']['phone'] = value,
                ),
                SizedBox(height: 3.h),
                TextFormField(
                  initialValue: _cvData['personalInfo']['address'],
                  decoration: const InputDecoration(
                    labelText: 'العنوان',
                    prefixIcon: Icon(Icons.location_on),
                  ),
                  onChanged: (value) => _cvData['personalInfo']['address'] = value,
                ),
                SizedBox(height: 3.h),
                TextFormField(
                  initialValue: _cvData['personalInfo']['summary'],
                  decoration: const InputDecoration(
                    labelText: 'النبذة الشخصية',
                    prefixIcon: Icon(Icons.description),
                    alignLabelWithHint: true,
                  ),
                  maxLines: 4,
                  onChanged: (value) => _cvData['personalInfo']['summary'] = value,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceStep() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الخبرات العملية',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: _addExperience,
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          if (_cvData['experience'].isEmpty)
            _buildEmptyState(
              'لا توجد خبرات مضافة',
              'اضغط على + لإضافة خبرة عملية',
              Icons.work,
            )
          else
            ..._cvData['experience'].asMap().entries.map((entry) {
              final index = entry.key;
              final exp = entry.value;
              
              return _buildExperienceCard(exp, index);
            }),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(Map<String, dynamic> exp, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 3.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        title: Text(
          exp['position']?.isNotEmpty == true ? exp['position'] : 'منصب جديد',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 4.w),
        ),
        subtitle: Text(exp['company'] ?? 'اسم الشركة'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _removeExperience(index),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              children: [
                TextFormField(
                  initialValue: exp['position'],
                  decoration: const InputDecoration(labelText: 'المنصب'),
                  onChanged: (value) => exp['position'] = value,
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  initialValue: exp['company'],
                  decoration: const InputDecoration(labelText: 'اسم الشركة'),
                  onChanged: (value) => exp['company'] = value,
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue: exp['startDate'],
                        decoration: const InputDecoration(labelText: 'تاريخ البداية'),
                        onChanged: (value) => exp['startDate'] = value,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: TextFormField(
                        initialValue: exp['endDate'],
                        decoration: const InputDecoration(labelText: 'تاريخ النهاية'),
                        onChanged: (value) => exp['endDate'] = value,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  initialValue: exp['description'],
                  decoration: const InputDecoration(
                    labelText: 'وصف المهام',
                    alignLabelWithHint: true,
                  ),
                  maxLines: 3,
                  onChanged: (value) => exp['description'] = value,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationStep() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'التعليم والمؤهلات',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: _addEducation,
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          if (_cvData['education'].isEmpty)
            _buildEmptyState(
              'لا توجد مؤهلات مضافة',
              'اضغط على + لإضافة مؤهل تعليمي',
              Icons.school,
            )
          else
            ..._cvData['education'].asMap().entries.map((entry) {
              final index = entry.key;
              final edu = entry.value;
              
              return _buildEducationCard(edu, index);
            }),
        ],
      ),
    );
  }

  Widget _buildEducationCard(Map<String, dynamic> edu, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 3.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        title: Text(
          edu['degree']?.isNotEmpty == true ? edu['degree'] : 'درجة علمية جديدة',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 4.w),
        ),
        subtitle: Text(edu['institution'] ?? 'اسم المؤسسة'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _removeEducation(index),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              children: [
                TextFormField(
                  initialValue: edu['degree'],
                  decoration: const InputDecoration(labelText: 'الدرجة العلمية'),
                  onChanged: (value) => edu['degree'] = value,
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  initialValue: edu['institution'],
                  decoration: const InputDecoration(labelText: 'اسم المؤسسة'),
                  onChanged: (value) => edu['institution'] = value,
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue: edu['startDate'],
                        decoration: const InputDecoration(labelText: 'سنة البداية'),
                        onChanged: (value) => edu['startDate'] = value,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: TextFormField(
                        initialValue: edu['endDate'],
                        decoration: const InputDecoration(labelText: 'سنة التخرج'),
                        onChanged: (value) => edu['endDate'] = value,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  initialValue: edu['grade'],
                  decoration: const InputDecoration(labelText: 'التقدير'),
                  onChanged: (value) => edu['grade'] = value,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsStep() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المهارات',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: _addSkill,
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          if (_cvData['skills'].isEmpty)
            _buildEmptyState(
              'لا توجد مهارات مضافة',
              'اضغط على + لإضافة مهارة',
              Icons.star,
            )
          else
            Wrap(
              spacing: 2.w,
              runSpacing: 1.h,
              children: _cvData['skills'].asMap().entries.map((entry) {
                final index = entry.key;
                final skill = entry.value;
                
                return Chip(
                  label: Text(skill),
                  deleteIcon: const Icon(Icons.close, size: 18),
                  onDeleted: () => _removeSkill(index),
                );
              }).toList(),
            ),

          SizedBox(height: 4.h),

          Text(
            'مهارات مقترحة',
            style: TextStyle(
              fontSize: 4.w,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 2.h),

          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: _getSuggestedSkills().map((skill) {
              return ActionChip(
                label: Text(skill),
                onPressed: () => _addSuggestedSkill(skill),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguagesStep() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'اللغات',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: _addLanguage,
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          if (_cvData['languages'].isEmpty)
            _buildEmptyState(
              'لا توجد لغات مضافة',
              'اضغط على + لإضافة لغة',
              Icons.language,
            )
          else
            ..._cvData['languages'].asMap().entries.map((entry) {
              final index = entry.key;
              final lang = entry.value;
              
              return _buildLanguageCard(lang, index);
            }),
        ],
      ),
    );
  }

  Widget _buildLanguageCard(Map<String, dynamic> lang, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: TextFormField(
              initialValue: lang['name'],
              decoration: const InputDecoration(labelText: 'اللغة'),
              onChanged: (value) => lang['name'] = value,
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: DropdownButtonFormField<String>(
              value: lang['level'],
              decoration: const InputDecoration(labelText: 'المستوى'),
              items: const [
                DropdownMenuItem(value: 'مبتدئ', child: Text('مبتدئ')),
                DropdownMenuItem(value: 'متوسط', child: Text('متوسط')),
                DropdownMenuItem(value: 'متقدم', child: Text('متقدم')),
                DropdownMenuItem(value: 'بطلاقة', child: Text('بطلاقة')),
                DropdownMenuItem(value: 'لغة أم', child: Text('لغة أم')),
              ],
              onChanged: (value) => lang['level'] = value,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _removeLanguage(index),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificationsStep() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الشهادات والدورات',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: _addCertification,
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          if (_cvData['certifications'].isEmpty)
            _buildEmptyState(
              'لا توجد شهادات مضافة',
              'اضغط على + لإضافة شهادة',
              Icons.card_membership,
            )
          else
            ..._cvData['certifications'].asMap().entries.map((entry) {
              final index = entry.key;
              final cert = entry.value;
              
              return _buildCertificationCard(cert, index);
            }),
        ],
      ),
    );
  }

  Widget _buildCertificationCard(Map<String, dynamic> cert, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 3.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        title: Text(
          cert['name']?.isNotEmpty == true ? cert['name'] : 'شهادة جديدة',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 4.w),
        ),
        subtitle: Text(cert['issuer'] ?? 'الجهة المانحة'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _removeCertification(index),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              children: [
                TextFormField(
                  initialValue: cert['name'],
                  decoration: const InputDecoration(labelText: 'اسم الشهادة'),
                  onChanged: (value) => cert['name'] = value,
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  initialValue: cert['issuer'],
                  decoration: const InputDecoration(labelText: 'الجهة المانحة'),
                  onChanged: (value) => cert['issuer'] = value,
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  initialValue: cert['date'],
                  decoration: const InputDecoration(labelText: 'تاريخ الحصول'),
                  onChanged: (value) => cert['date'] = value,
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  initialValue: cert['url'],
                  decoration: const InputDecoration(labelText: 'رابط الشهادة (اختياري)'),
                  onChanged: (value) => cert['url'] = value,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewStep() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'مراجعة السيرة الذاتية',
            style: TextStyle(
              fontSize: 5.w,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 3.h),

          // Personal Info Summary
          _buildReviewSection(
            'المعلومات الشخصية',
            Icons.person,
            [
              'الاسم: ${_cvData['personalInfo']['name']}',
              'البريد الإلكتروني: ${_cvData['personalInfo']['email']}',
              'الهاتف: ${_cvData['personalInfo']['phone']}',
              if (_cvData['personalInfo']['address'].isNotEmpty)
                'العنوان: ${_cvData['personalInfo']['address']}',
            ],
          ),

          // Experience Summary
          if (_cvData['experience'].isNotEmpty)
            _buildReviewSection(
              'الخبرات العملية',
              Icons.work,
              _cvData['experience'].map<String>((exp) => 
                '${exp['position']} في ${exp['company']}'
              ).toList(),
            ),

          // Education Summary
          if (_cvData['education'].isNotEmpty)
            _buildReviewSection(
              'التعليم',
              Icons.school,
              _cvData['education'].map<String>((edu) => 
                '${edu['degree']} من ${edu['institution']}'
              ).toList(),
            ),

          // Skills Summary
          if (_cvData['skills'].isNotEmpty)
            _buildReviewSection(
              'المهارات',
              Icons.star,
              [_cvData['skills'].join(', ')],
            ),

          SizedBox(height: 4.h),

          // Template Selection
          Text(
            'اختيار القالب',
            style: TextStyle(
              fontSize: 4.5.w,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 2.h),

          SizedBox(
            height: 25.h,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildTemplateCard('modern', 'حديث', Colors.blue),
                _buildTemplateCard('classic', 'تقليدي', Colors.green),
                _buildTemplateCard('creative', 'إبداعي', Colors.purple),
                _buildTemplateCard('minimal', 'بسيط', Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewSection(String title, IconData icon, List<String> items) {
    return Container(
      margin: EdgeInsets.only(bottom: 3.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              SizedBox(width: 2.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 4.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          ...items.map((item) => Padding(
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
                    item,
                    style: TextStyle(fontSize: 3.5.w),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTemplateCard(String id, String name, Color color) {
    final isSelected = _selectedTemplate == id;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTemplate = id;
        });
      },
      child: Container(
        width: 40.w,
        margin: EdgeInsets.only(left: 4.w),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade300,
            width: isSelected ? 3 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                margin: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Icon(
                    Icons.description,
                    size: 15.w,
                    color: color,
                  ),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(2.w),
              child: Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Theme.of(context).colorScheme.primary : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData icon, Widget content) {
    return Container(
      margin: EdgeInsets.only(bottom: 3.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              SizedBox(width: 2.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 4.5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          content,
        ],
      ),
    );
  }

  Widget _buildEmptyState(String title, String subtitle, IconData icon) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 12.w,
            color: Colors.grey.shade400,
          ),
          SizedBox(height: 2.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 4.w,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 3.w,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods
  void _addExperience() {
    setState(() {
      _cvData['experience'].add({
        'position': '',
        'company': '',
        'startDate': '',
        'endDate': '',
        'description': '',
      });
    });
  }

  void _removeExperience(int index) {
    setState(() {
      _cvData['experience'].removeAt(index);
    });
  }

  void _addEducation() {
    setState(() {
      _cvData['education'].add({
        'degree': '',
        'institution': '',
        'startDate': '',
        'endDate': '',
        'grade': '',
      });
    });
  }

  void _removeEducation(int index) {
    setState(() {
      _cvData['education'].removeAt(index);
    });
  }

  void _addSkill() {
    showDialog(
      context: context,
      builder: (context) {
        final controller = TextEditingController();
        return AlertDialog(
          title: const Text('إضافة مهارة'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'اكتب المهارة...',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  setState(() {
                    _cvData['skills'].add(controller.text);
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('إضافة'),
            ),
          ],
        );
      },
    );
  }

  void _removeSkill(int index) {
    setState(() {
      _cvData['skills'].removeAt(index);
    });
  }

  void _addSuggestedSkill(String skill) {
    if (!_cvData['skills'].contains(skill)) {
      setState(() {
        _cvData['skills'].add(skill);
      });
    }
  }

  void _addLanguage() {
    setState(() {
      _cvData['languages'].add({
        'name': '',
        'level': 'مبتدئ',
      });
    });
  }

  void _removeLanguage(int index) {
    setState(() {
      _cvData['languages'].removeAt(index);
    });
  }

  void _addCertification() {
    setState(() {
      _cvData['certifications'].add({
        'name': '',
        'issuer': '',
        'date': '',
        'url': '',
      });
    });
  }

  void _removeCertification(int index) {
    setState(() {
      _cvData['certifications'].removeAt(index);
    });
  }

  List<String> _getSuggestedSkills() {
    return [
      'Flutter',
      'Dart',
      'React',
      'JavaScript',
      'Python',
      'Java',
      'التصميم',
      'التسويق الرقمي',
      'إدارة المشاريع',
      'Excel',
      'PowerPoint',
      'Photoshop',
    ];
  }

  String _selectedTemplate = 'modern';

  void _generateCV() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إنشاء السيرة الذاتية'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            SizedBox(height: 2.h),
            const Text('جاري إنشاء سيرتك الذاتية...'),
          ],
        ),
      ),
    );

    // محاكاة عملية الإنشاء
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pop(context); // إغلاق الحوار
      Navigator.pop(context); // العودة للصفحة السابقة
      
      showCustomSnackBar(
        context,
        'تم إنشاء السيرة الذاتية بنجاح! ستجدها في مجلد التحميلات.',
      );
    });
  }
}
