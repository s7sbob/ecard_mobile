import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../core/providers/auth_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../utils/helpers.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            Consumer<AuthProvider>(
              builder: (context, authProvider, _) {
                final user = authProvider.user;
                
                return Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(6.w),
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
                    children: [
                      CircleAvatar(
                        radius: 12.w,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: user?.avatar != null
                            ? ClipOval(
                                child: Image.network(
                                  user!.avatar!,
                                  width: 24.w,
                                  height: 24.w,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Icon(
                                    Icons.person,
                                    size: 12.w,
                                    color: Colors.white,
                                  ),
                                ),
                              )
                            : Icon(
                                Icons.person,
                                size: 12.w,
                                color: Colors.white,
                              ),
                      ),
                      
                      SizedBox(height: 3.h),
                      
                      Text(
                        user?.name ?? 'المستخدم',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 5.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      Text(
                        user?.email ?? '',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 3.5.w,
                        ),
                      ),
                      
                      SizedBox(height: 2.h),
                      
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _getSubscriptionText(user?.subscription ?? 'free'),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 3.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            
            SizedBox(height: 4.h),
            
            // Account Settings
            _buildSectionTitle('إعدادات الحساب'),
            SizedBox(height: 2.h),
            
            _buildSettingItem(
              icon: Icons.person,
              title: 'الملف الشخصي',
              subtitle: 'تعديل معلومات الحساب',
              onTap: () => _showEditProfileDialog(),
            ),
            
            _buildSettingItem(
              icon: Icons.security,
              title: 'الأمان والخصوصية',
              subtitle: 'كلمة المرور والأمان',
              onTap: () => _showSecurityDialog(),
            ),
            
            _buildSettingItem(
              icon: Icons.notifications,
              title: 'الإشعارات',
              subtitle: 'إدارة الإشعارات',
              onTap: () => _showNotificationSettings(),
            ),
            
            SizedBox(height: 4.h),
            
            // App Settings
            _buildSectionTitle('إعدادات التطبيق'),
            SizedBox(height: 2.h),
            
            Consumer<ThemeProvider>(
              builder: (context, themeProvider, _) {
                return _buildSwitchItem(
                  icon: Icons.dark_mode,
                  title: 'الوضع الليلي',
                  subtitle: 'تفعيل الوضع الليلي',
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    themeProvider.toggleTheme();
                  },
                );
              },
            ),
            
            _buildSettingItem(
              icon: Icons.language,
              title: 'اللغة',
              subtitle: 'العربية',
              onTap: () => _showLanguageDialog(),
            ),
            
            _buildSettingItem(
              icon: Icons.storage,
              title: 'إدارة البيانات',
              subtitle: 'نسخ احتياطي واستعادة',
              onTap: () => _showDataManagementDialog(),
            ),
            
            SizedBox(height: 4.h),
            
            // Subscription
            _buildSectionTitle('الاشتراك'),
            SizedBox(height: 2.h),
            
            _buildSettingItem(
              icon: Icons.star,
              title: 'ترقية الاشتراك',
              subtitle: 'احصل على ميزات إضافية',
              onTap: () => context.push('/subscription'),
              trailing: Icon(
                Icons.upgrade,
                color: Colors.orange,
                size: 6.w,
              ),
            ),
            
            _buildSettingItem(
              icon: Icons.history,
              title: 'سجل المدفوعات',
              subtitle: 'عرض تاريخ المدفوعات',
              onTap: () => context.push('/payment-history'),
            ),
            
            SizedBox(height: 4.h),
            
            // Support & About
            _buildSectionTitle('الدعم والمساعدة'),
            SizedBox(height: 2.h),
            
            _buildSettingItem(
              icon: Icons.help_outline,
              title: 'مركز المساعدة',
              subtitle: 'الأسئلة الشائعة والدعم',
              onTap: () => _showHelpCenter(),
            ),
            
            _buildSettingItem(
              icon: Icons.feedback,
              title: 'إرسال ملاحظات',
              subtitle: 'ساعدنا في تحسين التطبيق',
              onTap: () => _showFeedbackDialog(),
            ),
            
            _buildSettingItem(
              icon: Icons.info_outline,
              title: 'حول التطبيق',
              subtitle: 'الإصدار والمعلومات',
              onTap: () => _showAboutDialog(),
            ),
            
            _buildSettingItem(
              icon: Icons.privacy_tip,
              title: 'الشروط والأحكام',
              subtitle: 'سياسة الخصوصية',
              onTap: () => _showTermsDialog(),
            ),
            
            SizedBox(height: 6.h),
            
            // Logout Button
            Container(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _showLogoutDialog,
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text(
                  'تسجيل الخروج',
                  style: TextStyle(color: Colors.red),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                ),
              ),
            ),
            
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 4.5.w,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.w),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 4.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 3.w,
            color: Colors.grey.shade600,
          ),
        ),
        trailing: trailing ?? Icon(
          Icons.arrow_forward_ios,
          size: 4.w,
          color: Colors.grey.shade400,
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.w),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            size: 5.w,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 4.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 3.w,
            color: Colors.grey.shade600,
          ),
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  String _getSubscriptionText(String subscription) {
    switch (subscription) {
      case 'core': return 'مزيون الأصيل';
      case 'pro': return 'مزيون برو';
      case 'pro-plus': return 'مزيون برو بلس';
      case 'business': return 'مزيون المؤسسي';
      default: return 'مجاني';
    }
  }

  void _showEditProfileDialog() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final user = authProvider.user;
    
    final nameController = TextEditingController(text: user?.name ?? '');
    final phoneController = TextEditingController(text: user?.phone ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تعديل الملف الشخصي'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'الاسم الكامل',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            SizedBox(height: 2.h),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: 'رقم الهاتف',
                prefixIcon: Icon(Icons.phone),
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
              // TODO: Update user profile
              Navigator.pop(context);
              showCustomSnackBar(context, 'تم حفظ التغييرات');
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void _showSecurityDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('الأمان والخصوصية'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.lock),
              title: const Text('تغيير كلمة المرور'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                _showChangePasswordDialog();
              },
            ),
            ListTile(
              leading: const Icon(Icons.fingerprint),
              title: const Text('المصادقة البيومترية'),
              trailing: Switch(
                value: false,
                onChanged: (value) {
                  showCustomSnackBar(context, 'ميزة المصادقة البيومترية قيد التطوير');
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog() {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تغيير كلمة المرور'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'كلمة المرور الحالية',
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            SizedBox(height: 2.h),
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'كلمة المرور الجديدة',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            SizedBox(height: 2.h),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'تأكيد كلمة المرور الجديدة',
                prefixIcon: Icon(Icons.lock_outline),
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
              // TODO: Change password logic
              Navigator.pop(context);
              showCustomSnackBar(context, 'تم تغيير كلمة المرور بنجاح');
            },
            child: const Text('تغيير'),
          ),
        ],
      ),
    );
  }

  void _showNotificationSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إعدادات الإشعارات'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              title: const Text('إشعارات البطاقات'),
              subtitle: const Text('عند مشاهدة أو مشاركة البطاقة'),
              value: true,
              onChanged: (value) {},
            ),
            SwitchListTile(
              title: const Text('إشعارات جهات الاتصال'),
              subtitle: const Text('عند إضافة جهة اتصال جديدة'),
              value: true,
              onChanged: (value) {},
            ),
            SwitchListTile(
              title: const Text('التحديثات والأخبار'),
              subtitle: const Text('آخر التحديثات والميزات'),
              value: false,
              onChanged: (value) {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('اختيار اللغة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('العربية'),
              value: 'ar',
              groupValue: 'ar',
              onChanged: (value) {
                Navigator.pop(context);
                showCustomSnackBar(context, 'تم تغيير اللغة إلى العربية');
              },
            ),
            RadioListTile<String>(
              title: const Text('English'),
              value: 'en',
              groupValue: 'ar',
              onChanged: (value) {
                Navigator.pop(context);
                showCustomSnackBar(context, 'Language changed to English');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showDataManagementDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إدارة البيانات'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.backup),
              title: const Text('نسخة احتياطية'),
              subtitle: const Text('حفظ البيانات في السحابة'),
              onTap: () {
                Navigator.pop(context);
                showCustomSnackBar(context, 'جاري إنشاء النسخة الاحتياطية...');
              },
            ),
            ListTile(
              leading: const Icon(Icons.restore),
              title: const Text('استعادة البيانات'),
              subtitle: const Text('استرداد البيانات من النسخة الاحتياطية'),
              onTap: () {
                Navigator.pop(context);
                showCustomSnackBar(context, 'جاري استعادة البيانات...');
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_forever, color: Colors.red),
              title: const Text('حذف جميع البيانات', style: TextStyle(color: Colors.red)),
              subtitle: const Text('حذف نهائي لجميع البيانات'),
              onTap: () {
                Navigator.pop(context);
                _showDeleteAllDataDialog();
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAllDataDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تحذير'),
        content: const Text('هل أنت متأكد من حذف جميع البيانات؟ هذا الإجراء لا يمكن التراجع عنه.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              showCustomSnackBar(context, 'تم حذف جميع البيانات', isError: true);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showHelpCenter() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('مركز المساعدة'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.help),
                title: const Text('الأسئلة الشائعة'),
                onTap: () {
                  Navigator.pop(context);
                  showCustomSnackBar(context, 'صفحة الأسئلة الشائعة قيد التطوير');
                },
              ),
              ListTile(
                leading: const Icon(Icons.video_library),
                title: const Text('فيديوهات تعليمية'),
                onTap: () {
                  Navigator.pop(context);
                  showCustomSnackBar(context, 'الفيديوهات التعليمية قيد التطوير');
                },
              ),
              ListTile(
                leading: const Icon(Icons.support_agent),
                title: const Text('التواصل مع الدعم'),
                onTap: () {
                  Navigator.pop(context);
                  showCustomSnackBar(context, 'سيتم توجيهك لفريق الدعم');
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _showFeedbackDialog() {
    final feedbackController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إرسال ملاحظات'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'نحن نقدر آرائكم وملاحظاتكم لتحسين التطبيق',
              style: TextStyle(fontSize: 3.5.w),
            ),
            SizedBox(height: 2.h),
            TextField(
              controller: feedbackController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'اكتب ملاحظاتك هنا...',
                border: OutlineInputBorder(),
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
              showCustomSnackBar(context, 'شكراً لك! تم إرسال ملاحظاتك');
            },
            child: const Text('إرسال'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حول مزيون'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.credit_card,
              size: 15.w,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 2.h),
            Text(
              'مزيون - Mazyone',
              style: TextStyle(
                fontSize: 5.w,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text('الإصدار 1.0.0'),
            SizedBox(height: 2.h),
            Text(
              'تطبيق البطاقات الرقمية الأول في المنطقة',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 3.5.w),
            ),
            SizedBox(height: 2.h),
            Text(
              '© 2024 Mazyone. جميع الحقوق محفوظة.',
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
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _showTermsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('الشروط والأحكام'),
        content: SingleChildScrollView(
          child: Text(
            '''شروط وأحكام استخدام تطبيق مزيون

1. القبول بالشروط
باستخدامك لتطبيق مزيون، فإنك توافق على الالتزام بهذه الشروط والأحكام.

2. الاستخدام المسموح
يُسمح لك باستخدام التطبيق لإنشاء وإدارة بطاقاتك الرقمية بطريقة قانونية ومناسبة.

3. الخصوصية
نحن نلتزم بحماية خصوصيتك وبياناتك الشخصية وفقاً لسياسة الخصوصية.

4. المسؤولية
نحن غير مسؤولين عن أي أضرار قد تنتج عن استخدام التطبيق.

5. التعديلات
نحتفظ بالحق في تعديل هذه الشروط في أي وقت.

للحصول على النص الكامل، يرجى زيارة موقعنا الإلكتروني.''',
            style: TextStyle(fontSize: 3.w),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final authProvider = Provider.of<AuthProvider>(context, listen: false);
              await authProvider.logout();
              if (mounted) {
                context.go('/login');
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
  }
}
