import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/additional_fields_widget.dart';
import './widgets/card_preview_widget.dart';
import './widgets/color_picker_widget.dart';
import './widgets/contact_details_form_widget.dart';
import './widgets/personal_info_form_widget.dart';
import './widgets/photo_section_widget.dart';
import './widgets/social_links_form_widget.dart';
import './widgets/template_selector_widget.dart';

class BusinessCardCreation extends StatefulWidget {
  const BusinessCardCreation({Key? key}) : super(key: key);

  @override
  State<BusinessCardCreation> createState() => _BusinessCardCreationState();
}

class _BusinessCardCreationState extends State<BusinessCardCreation> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final PageController _pageController = PageController();

  // Form Controllers
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _jobTitleController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _linkedinController = TextEditingController();
  final TextEditingController _twitterController = TextEditingController();
  final TextEditingController _instagramController = TextEditingController();
  final TextEditingController _facebookController = TextEditingController();

  // Card Data
  Map<String, dynamic> _cardData = {};
  String _selectedTemplate = 'modern';
  Color _selectedColor = const Color(0xFF2C3E50);
  String? _profileImagePath;
  Map<String, String> _additionalFields = {};

  // UI State
  int _currentStep = 0;
  bool _isPreviewMode = false;
  bool _isSaving = false;

  final List<String> _stepTitles = [
    'Personal Info',
    'Contact Details',
    'Social Links',
    'Photo & Design',
    'Additional Fields',
  ];

  @override
  void initState() {
    super.initState();
    _initializeCardData();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _jobTitleController.dispose();
    _companyController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    _addressController.dispose();
    _linkedinController.dispose();
    _twitterController.dispose();
    _instagramController.dispose();
    _facebookController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _initializeCardData() {
    _cardData = {
      'fullName': '',
      'jobTitle': '',
      'company': '',
      'phone': '',
      'email': '',
      'website': '',
      'address': '',
      'linkedin': '',
      'twitter': '',
      'instagram': '',
      'facebook': '',
      'profileImage': null,
      'template': _selectedTemplate,
      'color': _selectedColor.value,
      'additionalFields': {},
      'createdAt': DateTime.now().toIso8601String(),
    };
  }

  void _updateCardData(String field) {
    setState(() {
      switch (field) {
        case 'fullName':
          _cardData['fullName'] = _fullNameController.text;
          break;
        case 'jobTitle':
          _cardData['jobTitle'] = _jobTitleController.text;
          break;
        case 'company':
          _cardData['company'] = _companyController.text;
          break;
        case 'phone':
          _cardData['phone'] = _phoneController.text;
          break;
        case 'email':
          _cardData['email'] = _emailController.text;
          break;
        case 'website':
          _cardData['website'] = _websiteController.text;
          break;
        case 'address':
          _cardData['address'] = _addressController.text;
          break;
        case 'linkedin':
          _cardData['linkedin'] = _linkedinController.text;
          break;
        case 'twitter':
          _cardData['twitter'] = _twitterController.text;
          break;
        case 'instagram':
          _cardData['instagram'] = _instagramController.text;
          break;
        case 'facebook':
          _cardData['facebook'] = _facebookController.text;
          break;
      }
    });
  }

  void _onImageSelected(String? imagePath) {
    setState(() {
      _profileImagePath = imagePath;
      _cardData['profileImage'] = imagePath;
    });
  }

  void _onTemplateSelected(String template) {
    setState(() {
      _selectedTemplate = template;
      _cardData['template'] = template;
    });
  }

  void _onColorSelected(Color color) {
    setState(() {
      _selectedColor = color;
      _cardData['color'] = color.value;
    });
  }

  void _onAdditionalFieldsChanged(Map<String, String> fields) {
    setState(() {
      _additionalFields = fields;
      _cardData['additionalFields'] = fields;
    });
  }

  bool _isStepValid(int step) {
    switch (step) {
      case 0: // Personal Info
        return _fullNameController.text.trim().isNotEmpty &&
            _jobTitleController.text.trim().isNotEmpty &&
            _companyController.text.trim().isNotEmpty;
      case 1: // Contact Details
        return _phoneController.text.trim().isNotEmpty &&
            _emailController.text.trim().isNotEmpty &&
            _isValidEmail(_emailController.text.trim());
      case 2: // Social Links
        return true; // Optional step
      case 3: // Photo & Design
        return true; // Optional step
      case 4: // Additional Fields
        return true; // Optional step
      default:
        return false;
    }
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  void _nextStep() {
    if (_currentStep < _stepTitles.length - 1) {
      if (_isStepValid(_currentStep)) {
        setState(() {
          _currentStep++;
        });
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        _showValidationError();
      }
    }
  }

  void _previousStep() {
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

  void _showValidationError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Please fill in all required fields'),
        backgroundColor: AppTheme.lightTheme.colorScheme.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _saveCard() async {
    if (!_isStepValid(0) || !_isStepValid(1)) {
      _showValidationError();
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      // Simulate saving process
      await Future.delayed(const Duration(seconds: 2));

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                CustomIconWidget(
                  iconName: 'check_circle',
                  color: Colors.white,
                  size: 20,
                ),
                SizedBox(width: 2.w),
                Text('Business card created successfully!'),
              ],
            ),
            backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
            behavior: SnackBarBehavior.floating,
          ),
        );

        // Navigate to dashboard after short delay
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            Navigator.pushReplacementNamed(context, '/dashboard-home');
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save card. Please try again.'),
            backgroundColor: AppTheme.lightTheme.colorScheme.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  void _togglePreviewMode() {
    setState(() {
      _isPreviewMode = !_isPreviewMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(_isPreviewMode ? 'Card Preview' : 'Create Card'),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.appBarTheme.foregroundColor!,
            size: 24,
          ),
        ),
        actions: [
          if (!_isPreviewMode)
            IconButton(
              onPressed: _togglePreviewMode,
              icon: CustomIconWidget(
                iconName: 'preview',
                color: AppTheme.lightTheme.appBarTheme.foregroundColor!,
                size: 24,
              ),
              tooltip: 'Preview Card',
            ),
          if (_isPreviewMode)
            IconButton(
              onPressed: _togglePreviewMode,
              icon: CustomIconWidget(
                iconName: 'edit',
                color: AppTheme.lightTheme.appBarTheme.foregroundColor!,
                size: 24,
              ),
              tooltip: 'Edit Card',
            ),
        ],
      ),
      body: _isPreviewMode ? _buildPreviewMode() : _buildEditMode(),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildPreviewMode() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 4.h),
          CardPreviewWidget(
            cardData: _cardData,
            selectedTemplate: _selectedTemplate,
            selectedColor: _selectedColor,
          ),
          SizedBox(height: 4.h),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Card Details',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                _buildDetailRow('Name', _cardData['fullName'] ?? ''),
                _buildDetailRow('Title', _cardData['jobTitle'] ?? ''),
                _buildDetailRow('Company', _cardData['company'] ?? ''),
                _buildDetailRow('Phone', _cardData['phone'] ?? ''),
                _buildDetailRow('Email', _cardData['email'] ?? ''),
                if (_cardData['website']?.isNotEmpty == true)
                  _buildDetailRow('Website', _cardData['website']),
                if (_cardData['address']?.isNotEmpty == true)
                  _buildDetailRow('Address', _cardData['address']),
                if (_additionalFields.isNotEmpty) ...[
                  SizedBox(height: 1.h),
                  Text(
                    'Additional Information',
                    style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  ..._additionalFields.entries.map(
                    (entry) => _buildDetailRow(entry.key, entry.value),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(bottom: 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 25.w,
            child: Text(
              '$label:',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditMode() {
    return Column(
      children: [
        _buildStepIndicator(),
        Expanded(
          child: Form(
            key: _formKey,
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentStep = index;
                });
              },
              children: [
                _buildPersonalInfoStep(),
                _buildContactDetailsStep(),
                _buildSocialLinksStep(),
                _buildPhotoDesignStep(),
                _buildAdditionalFieldsStep(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Row(
        children: List.generate(_stepTitles.length, (index) {
          final isActive = index == _currentStep;
          final isCompleted = index < _currentStep;

          return Expanded(
            child: Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? AppTheme.lightTheme.colorScheme.tertiary
                        : isActive
                            ? AppTheme.lightTheme.colorScheme.primary
                            : AppTheme.lightTheme.colorScheme.outline
                                .withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: isCompleted
                        ? CustomIconWidget(
                            iconName: 'check',
                            color: Colors.white,
                            size: 16,
                          )
                        : Text(
                            '${index + 1}',
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: isActive
                                  ? Colors.white
                                  : AppTheme
                                      .lightTheme.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
                if (index < _stepTitles.length - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      margin: EdgeInsets.symmetric(horizontal: 1.w),
                      color: isCompleted
                          ? AppTheme.lightTheme.colorScheme.tertiary
                          : AppTheme.lightTheme.colorScheme.outline
                              .withValues(alpha: 0.3),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPersonalInfoStep() {
    return SingleChildScrollView(
      child: Column(
        children: [
          CardPreviewWidget(
            cardData: _cardData,
            selectedTemplate: _selectedTemplate,
            selectedColor: _selectedColor,
          ),
          PersonalInfoFormWidget(
            fullNameController: _fullNameController,
            jobTitleController: _jobTitleController,
            companyController: _companyController,
            onFieldChanged: _updateCardData,
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  Widget _buildContactDetailsStep() {
    return SingleChildScrollView(
      child: Column(
        children: [
          CardPreviewWidget(
            cardData: _cardData,
            selectedTemplate: _selectedTemplate,
            selectedColor: _selectedColor,
          ),
          ContactDetailsFormWidget(
            phoneController: _phoneController,
            emailController: _emailController,
            websiteController: _websiteController,
            addressController: _addressController,
            onFieldChanged: _updateCardData,
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  Widget _buildSocialLinksStep() {
    return SingleChildScrollView(
      child: Column(
        children: [
          CardPreviewWidget(
            cardData: _cardData,
            selectedTemplate: _selectedTemplate,
            selectedColor: _selectedColor,
          ),
          SocialLinksFormWidget(
            linkedinController: _linkedinController,
            twitterController: _twitterController,
            instagramController: _instagramController,
            facebookController: _facebookController,
            onFieldChanged: _updateCardData,
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  Widget _buildPhotoDesignStep() {
    return SingleChildScrollView(
      child: Column(
        children: [
          CardPreviewWidget(
            cardData: _cardData,
            selectedTemplate: _selectedTemplate,
            selectedColor: _selectedColor,
          ),
          PhotoSectionWidget(
            currentImagePath: _profileImagePath,
            onImageSelected: _onImageSelected,
          ),
          TemplateSelectorWidget(
            selectedTemplate: _selectedTemplate,
            onTemplateSelected: _onTemplateSelected,
          ),
          ColorPickerWidget(
            selectedColor: _selectedColor,
            onColorSelected: _onColorSelected,
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  Widget _buildAdditionalFieldsStep() {
    return SingleChildScrollView(
      child: Column(
        children: [
          CardPreviewWidget(
            cardData: _cardData,
            selectedTemplate: _selectedTemplate,
            selectedColor: _selectedColor,
          ),
          AdditionalFieldsWidget(
            additionalFields: _additionalFields,
            onFieldsChanged: _onAdditionalFieldsChanged,
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    if (_isPreviewMode) {
      return Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 6.h,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _saveCard,
              child: _isSaving
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 5.w,
                          height: 5.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.lightTheme.colorScheme.onPrimary,
                            ),
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Text('Saving Card...'),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'save',
                          color: AppTheme.lightTheme.colorScheme.onPrimary,
                          size: 20,
                        ),
                        SizedBox(width: 2.w),
                        Text('Save Business Card'),
                      ],
                    ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            if (_currentStep > 0)
              Expanded(
                child: OutlinedButton(
                  onPressed: _previousStep,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'arrow_back',
                        color: AppTheme.lightTheme.colorScheme.primary,
                        size: 16,
                      ),
                      SizedBox(width: 2.w),
                      Text('Previous'),
                    ],
                  ),
                ),
              ),
            if (_currentStep > 0) SizedBox(width: 4.w),
            Expanded(
              flex: _currentStep == 0 ? 1 : 1,
              child: ElevatedButton(
                onPressed: _currentStep == _stepTitles.length - 1
                    ? _togglePreviewMode
                    : _nextStep,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_currentStep == _stepTitles.length - 1
                        ? 'Preview'
                        : 'Next'),
                    SizedBox(width: 2.w),
                    CustomIconWidget(
                      iconName: _currentStep == _stepTitles.length - 1
                          ? 'preview'
                          : 'arrow_forward',
                      color: AppTheme.lightTheme.colorScheme.onPrimary,
                      size: 16,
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
}
