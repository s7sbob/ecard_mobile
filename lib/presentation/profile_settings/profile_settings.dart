import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/language_selector_widget.dart';
import './widgets/profile_header_widget.dart';
import './widgets/settings_item_widget.dart';
import './widgets/settings_section_widget.dart';
import './widgets/theme_selector_widget.dart';
import './widgets/toggle_setting_widget.dart';

class ProfileSettings extends StatefulWidget {
  const ProfileSettings({Key? key}) : super(key: key);

  @override
  State<ProfileSettings> createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings> {
  // Mock user profile data
  final Map<String, dynamic> userProfile = {
    "id": 1,
    "name": "Ahmed Al-Rashid",
    "title": "Senior Business Development Manager",
    "company": "Emirates Technology Solutions",
    "email": "ahmed.alrashid@ets.ae",
    "phone": "+971 50 123 4567",
    "profileImage":
        "https://images.pexels.com/photos/2379004/pexels-photo-2379004.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    "location": "Dubai, UAE",
    "joinDate": "2023-01-15",
  };

  // Settings state
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _marketingEmails = false;
  bool _cardViewNotifications = true;
  bool _weeklyReports = true;
  bool _biometricAuth = false;
  bool _autoBackup = true;
  bool _shareAnalytics = false;
  String _selectedLanguage = "en";
  String _selectedTheme = "light";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Profile Settings",
          style: AppTheme.lightTheme.appBarTheme.titleTextStyle,
        ),
        backgroundColor: AppTheme.lightTheme.appBarTheme.backgroundColor,
        foregroundColor: AppTheme.lightTheme.appBarTheme.foregroundColor,
        elevation: AppTheme.lightTheme.appBarTheme.elevation,
        centerTitle: AppTheme.lightTheme.appBarTheme.centerTitle,
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.appBarTheme.foregroundColor!,
            size: 24,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: 'help_outline',
              color: AppTheme.lightTheme.appBarTheme.foregroundColor!,
              size: 24,
            ),
            onPressed: _showHelpDialog,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            ProfileHeaderWidget(
              userProfile: userProfile,
              onEditProfile: () =>
                  Navigator.pushNamed(context, '/business-card-creation'),
            ),

            SizedBox(height: 3.h),

            // Account Settings Section
            SettingsSectionWidget(
              title: "Account Settings",
              children: [
                SettingsItemWidget(
                  title: "Edit Profile",
                  subtitle: "Update your personal information",
                  iconName: 'person',
                  onTap: () =>
                      Navigator.pushNamed(context, '/business-card-creation'),
                ),
                SettingsItemWidget(
                  title: "Change Password",
                  subtitle: "Update your account password",
                  iconName: 'lock',
                  onTap: _showChangePasswordDialog,
                ),
                SettingsItemWidget(
                  title: "Email Preferences",
                  subtitle: "Manage email communication settings",
                  iconName: 'email',
                  onTap: _showEmailPreferencesDialog,
                ),
                SettingsItemWidget(
                  title: "Privacy Settings",
                  subtitle: "Control your data and visibility",
                  iconName: 'privacy_tip',
                  onTap: _showPrivacySettingsDialog,
                  showDivider: false,
                ),
              ],
            ),

            // App Preferences Section
            SettingsSectionWidget(
              title: "App Preferences",
              children: [
                LanguageSelectorWidget(
                  currentLanguage: _selectedLanguage,
                  onLanguageChanged: (language) {
                    setState(() {
                      _selectedLanguage = language;
                    });
                    _showLanguageChangeSnackBar(language);
                  },
                ),
                Divider(
                  height: 1,
                  thickness: 0.5,
                  indent: 17.w,
                  color: AppTheme.lightTheme.dividerColor,
                ),
                ThemeSelectorWidget(
                  currentTheme: _selectedTheme,
                  onThemeChanged: (theme) {
                    setState(() {
                      _selectedTheme = theme;
                    });
                    _showThemeChangeSnackBar(theme);
                  },
                ),
                Divider(
                  height: 1,
                  thickness: 0.5,
                  indent: 17.w,
                  color: AppTheme.lightTheme.dividerColor,
                ),
                SettingsItemWidget(
                  title: "Default Card Template",
                  subtitle: "Choose your preferred business card design",
                  iconName: 'credit_card',
                  onTap: _showTemplateSelector,
                  showDivider: false,
                ),
              ],
            ),

            // Notifications Section
            SettingsSectionWidget(
              title: "Notifications",
              children: [
                ToggleSettingWidget(
                  title: "Push Notifications",
                  subtitle: "Receive notifications on your device",
                  iconName: 'notifications',
                  value: _pushNotifications,
                  onChanged: (value) {
                    setState(() {
                      _pushNotifications = value;
                    });
                  },
                ),
                ToggleSettingWidget(
                  title: "New Connections",
                  subtitle: "Get notified when someone adds your card",
                  iconName: 'person_add',
                  value: _cardViewNotifications,
                  onChanged: (value) {
                    setState(() {
                      _cardViewNotifications = value;
                    });
                  },
                ),
                ToggleSettingWidget(
                  title: "Weekly Summary",
                  subtitle: "Receive weekly activity reports",
                  iconName: 'analytics',
                  value: _weeklyReports,
                  onChanged: (value) {
                    setState(() {
                      _weeklyReports = value;
                    });
                  },
                ),
                ToggleSettingWidget(
                  title: "Marketing Communications",
                  subtitle: "Receive updates about new features",
                  iconName: 'campaign',
                  value: _marketingEmails,
                  onChanged: (value) {
                    setState(() {
                      _marketingEmails = value;
                    });
                  },
                  showDivider: false,
                ),
              ],
            ),

            // Security Section
            SettingsSectionWidget(
              title: "Security & Privacy",
              children: [
                ToggleSettingWidget(
                  title: "Biometric Authentication",
                  subtitle: "Use Face ID or Touch ID to secure app",
                  iconName: 'fingerprint',
                  value: _biometricAuth,
                  onChanged: (value) {
                    setState(() {
                      _biometricAuth = value;
                    });
                    _showBiometricDialog(value);
                  },
                ),
                ToggleSettingWidget(
                  title: "Auto Backup",
                  subtitle: "Automatically backup your data to cloud",
                  iconName: 'backup',
                  value: _autoBackup,
                  onChanged: (value) {
                    setState(() {
                      _autoBackup = value;
                    });
                  },
                ),
                ToggleSettingWidget(
                  title: "Share Analytics",
                  subtitle: "Help improve the app with usage data",
                  iconName: 'analytics',
                  value: _shareAnalytics,
                  onChanged: (value) {
                    setState(() {
                      _shareAnalytics = value;
                    });
                  },
                  showDivider: false,
                ),
              ],
            ),

            // Business Features Section
            SettingsSectionWidget(
              title: "Business Features",
              children: [
                SettingsItemWidget(
                  title: "Analytics Dashboard",
                  subtitle: "View detailed card performance metrics",
                  iconName: 'dashboard',
                  onTap: _showAnalyticsDashboard,
                  trailing: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.secondary
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "PRO",
                      style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SettingsItemWidget(
                  title: "Export Data",
                  subtitle: "Download your business cards and contacts",
                  iconName: 'download',
                  onTap: _showExportOptions,
                ),
                SettingsItemWidget(
                  title: "Backup Settings",
                  subtitle: "Manage cloud backup and sync options",
                  iconName: 'cloud_sync',
                  onTap: _showBackupSettings,
                ),
                SettingsItemWidget(
                  title: "Premium Upgrade",
                  subtitle: "Unlock advanced features and analytics",
                  iconName: 'star',
                  onTap: _showPremiumUpgrade,
                  trailing: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.lightTheme.colorScheme.secondary,
                          AppTheme.lightTheme.colorScheme.tertiary,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "UPGRADE",
                      style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  showDivider: false,
                ),
              ],
            ),

            // Help & Support Section
            SettingsSectionWidget(
              title: "Help & Support",
              children: [
                SettingsItemWidget(
                  title: "FAQ",
                  subtitle: "Find answers to common questions",
                  iconName: 'help',
                  onTap: _showFAQ,
                ),
                SettingsItemWidget(
                  title: "Contact Support",
                  subtitle: "Get help from our support team",
                  iconName: 'support_agent',
                  onTap: _showContactSupport,
                ),
                SettingsItemWidget(
                  title: "Tutorial Replay",
                  subtitle: "Watch the app introduction again",
                  iconName: 'play_circle',
                  onTap: () => Navigator.pushNamed(context, '/onboarding-flow'),
                ),
                SettingsItemWidget(
                  title: "App Version",
                  subtitle: "Version 1.2.3 (Build 456)",
                  iconName: 'info',
                  onTap: _showAppInfo,
                  showDivider: false,
                ),
              ],
            ),

            // Danger Zone
            Container(
              margin: EdgeInsets.only(top: 2.h, bottom: 4.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                    child: Text(
                      "Danger Zone",
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.lightTheme.colorScheme.error,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.lightTheme.colorScheme.error
                            .withValues(alpha: 0.3),
                      ),
                    ),
                    child: SettingsItemWidget(
                      title: "Delete Account",
                      subtitle: "Permanently delete your account and all data",
                      iconName: 'delete_forever',
                      onTap: _showDeleteAccountDialog,
                      showDivider: false,
                      trailing: CustomIconWidget(
                        iconName: 'warning',
                        color: AppTheme.lightTheme.colorScheme.error,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Help & Support",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Need assistance with your ECard Mobile app?",
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              Text(
                "• Check our FAQ section for quick answers\n• Contact our support team for personalized help\n• Watch tutorial videos to learn new features\n• Join our community forum for tips and tricks",
                style: AppTheme.lightTheme.textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Got it",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showChangePasswordDialog() {
    final TextEditingController currentPasswordController =
        TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmPasswordController =
        TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Change Password",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: currentPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Current Password",
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: newPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "New Password",
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: confirmPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Confirm New Password",
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Cancel",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Validate passwords
                if (newPasswordController.text ==
                    confirmPasswordController.text) {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Password updated successfully")),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Passwords do not match")),
                  );
                }
              },
              child: Text("Update"),
            ),
          ],
        );
      },
    );
  }

  void _showEmailPreferencesDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                "Email Preferences",
                style: AppTheme.lightTheme.textTheme.titleLarge,
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SwitchListTile(
                    title: Text("Email Notifications"),
                    subtitle: Text("Receive important updates via email"),
                    value: _emailNotifications,
                    onChanged: (value) {
                      setState(() {
                        _emailNotifications = value;
                      });
                    },
                  ),
                  SwitchListTile(
                    title: Text("Marketing Emails"),
                    subtitle: Text("Receive promotional content and tips"),
                    value: _marketingEmails,
                    onChanged: (value) {
                      setState(() {
                        _marketingEmails = value;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    "Cancel",
                    style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Email preferences updated")),
                    );
                  },
                  child: Text("Save"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showPrivacySettingsDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Privacy Settings",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Control who can see your business card and contact information:",
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              Text(
                "• Public: Anyone can view your card\n• Connections Only: Only your contacts can see details\n• Private: Card visible only when you share directly",
                style: AppTheme.lightTheme.textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Manage Privacy",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showLanguageChangeSnackBar(String language) {
    final String languageName = language == "ar" ? "Arabic" : "English";
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Language changed to $languageName"),
        action: SnackBarAction(
          label: "Restart App",
          onPressed: () {
            // In a real app, this would restart the app to apply RTL changes
          },
        ),
      ),
    );
  }

  void _showThemeChangeSnackBar(String theme) {
    final String themeName = theme == "dark"
        ? "Dark"
        : theme == "light"
            ? "Light"
            : "System";
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Theme changed to $themeName")),
    );
  }

  void _showTemplateSelector() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Default Card Template",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Text(
            "Choose your preferred business card design template that will be used by default when creating new cards.",
            style: AppTheme.lightTheme.textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Browse Templates",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showBiometricDialog(bool enabled) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            enabled
                ? "Biometric Authentication Enabled"
                : "Biometric Authentication Disabled",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Text(
            enabled
                ? "Your app is now secured with biometric authentication. You'll need to use Face ID or Touch ID to access the app."
                : "Biometric authentication has been disabled. You can re-enable it anytime in settings.",
            style: AppTheme.lightTheme.textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "OK",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showAnalyticsDashboard() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Analytics Dashboard",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Premium Feature",
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                "Get detailed insights about your business card performance:\n\n• Card view statistics\n• Contact engagement metrics\n• Geographic distribution\n• Time-based analytics",
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Maybe Later",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showPremiumUpgrade();
              },
              child: Text("Upgrade Now"),
            ),
          ],
        );
      },
    );
  }

  void _showExportOptions() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Export Data",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'contact_page',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                title: Text("Export Contacts"),
                subtitle: Text("Download all your contacts as CSV"),
                onTap: () {
                  Navigator.of(context).pop();
                  _exportContacts();
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'credit_card',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                title: Text("Export Business Cards"),
                subtitle: Text("Download your cards as PDF"),
                onTap: () {
                  Navigator.of(context).pop();
                  _exportBusinessCards();
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'analytics',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                title: Text("Export Analytics"),
                subtitle: Text("Download usage statistics"),
                onTap: () {
                  Navigator.of(context).pop();
                  _exportAnalytics();
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Cancel",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _exportContacts() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Contacts exported successfully"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _exportBusinessCards() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Business cards exported as PDF"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _exportAnalytics() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Analytics data exported successfully"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showBackupSettings() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Backup Settings",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Cloud Backup Status: ${_autoBackup ? 'Enabled' : 'Disabled'}",
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                "Last Backup: Today, 2:30 PM\nNext Backup: Tomorrow, 2:30 PM\nBackup Size: 2.4 MB",
                style: AppTheme.lightTheme.textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Close",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Backup started")),
                );
              },
              child: Text("Backup Now"),
            ),
          ],
        );
      },
    );
  }

  void _showPremiumUpgrade() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Upgrade to Premium",
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.secondary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Unlock Premium Features:",
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                "✓ Advanced Analytics Dashboard\n✓ Unlimited Business Cards\n✓ Custom Branding Options\n✓ Priority Customer Support\n✓ Advanced Export Options\n✓ Team Collaboration Tools",
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              Container(
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.secondary
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'star',
                      color: AppTheme.lightTheme.colorScheme.secondary,
                      size: 20,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      "\$9.99/month or \$99.99/year",
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Maybe Later",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
              ),
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Redirecting to payment...")),
                );
              },
              child: Text("Upgrade Now"),
            ),
          ],
        );
      },
    );
  }

  void _showFAQ() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Frequently Asked Questions",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFAQItem("How do I create a business card?",
                    "Tap the '+' button on the home screen and follow the guided setup process."),
                _buildFAQItem("Can I share my card offline?",
                    "Yes, your QR code works offline and recipients can save your contact information."),
                _buildFAQItem("How do I backup my data?",
                    "Enable auto-backup in settings or manually backup from the Business Features section."),
                _buildFAQItem("Is my data secure?",
                    "Yes, all data is encrypted and stored securely. You control who can see your information."),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Close",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            answer,
            style: AppTheme.lightTheme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  void _showContactSupport() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Contact Support",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'email',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                title: Text("Email Support"),
                subtitle: Text("support@ecardmobile.com"),
                onTap: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Opening email client...")),
                  );
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'chat',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                title: Text("Live Chat"),
                subtitle: Text("Chat with our support team"),
                onTap: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Starting live chat...")),
                  );
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'phone',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                title: Text("Phone Support"),
                subtitle: Text("+1 (555) 123-4567"),
                onTap: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Calling support...")),
                  );
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Cancel",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showAppInfo() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "App Information",
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "ECard Mobile",
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                "Version: 1.2.3 (Build 456)\nRelease Date: August 10, 2025\nDeveloper: ECard Technologies\nLicense: Commercial",
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              Text(
                "© 2025 ECard Technologies. All rights reserved.",
                style: AppTheme.lightTheme.textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Close",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Delete Account",
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.error,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'warning',
                    color: AppTheme.lightTheme.colorScheme.error,
                    size: 24,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    "Warning",
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              Text(
                "This action cannot be undone. Deleting your account will permanently remove:",
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              SizedBox(height: 1.h),
              Text(
                "• All your business cards\n• Contact information\n• Analytics data\n• Account settings\n• Backup data",
                style: AppTheme.lightTheme.textTheme.bodySmall,
              ),
              SizedBox(height: 2.h),
              Text(
                "We recommend exporting your data before proceeding.",
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Cancel",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showExportOptions();
              },
              child: Text(
                "Export Data First",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.colorScheme.error,
              ),
              onPressed: () {
                Navigator.of(context).pop();
                _confirmDeleteAccount();
              },
              child: Text(
                "Delete Account",
                style: TextStyle(
                  color: AppTheme.lightTheme.colorScheme.onError,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _confirmDeleteAccount() {
    final TextEditingController confirmationController =
        TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Final Confirmation",
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.error,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Type 'DELETE' to confirm account deletion:",
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: confirmationController,
                decoration: const InputDecoration(
                  hintText: "Type DELETE here",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Cancel",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.colorScheme.error,
              ),
              onPressed: () {
                if (confirmationController.text == "DELETE") {
                  Navigator.of(context).pop();
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/login-screen', (route) => false);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Account deleted successfully")),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Please type 'DELETE' to confirm")),
                  );
                }
              },
              child: Text(
                "Delete Forever",
                style: TextStyle(
                  color: AppTheme.lightTheme.colorScheme.onError,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
