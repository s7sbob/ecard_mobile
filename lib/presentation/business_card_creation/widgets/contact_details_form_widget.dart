import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ContactDetailsFormWidget extends StatelessWidget {
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final TextEditingController websiteController;
  final TextEditingController addressController;
  final Function(String) onFieldChanged;

  const ContactDetailsFormWidget({
    Key? key,
    required this.phoneController,
    required this.emailController,
    required this.websiteController,
    required this.addressController,
    required this.onFieldChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'contact_phone',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                'Contact Details',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          _buildTextField(
            controller: phoneController,
            label: 'Phone Number',
            hint: '+1 (555) 123-4567',
            icon: 'phone',
            keyboardType: TextInputType.phone,
            isRequired: true,
            onChanged: (value) => onFieldChanged('phone'),
          ),
          SizedBox(height: 2.h),
          _buildTextField(
            controller: emailController,
            label: 'Email Address',
            hint: 'your.email@company.com',
            icon: 'email',
            keyboardType: TextInputType.emailAddress,
            isRequired: true,
            onChanged: (value) => onFieldChanged('email'),
          ),
          SizedBox(height: 2.h),
          _buildTextField(
            controller: websiteController,
            label: 'Website',
            hint: 'www.yourwebsite.com',
            icon: 'language',
            keyboardType: TextInputType.url,
            onChanged: (value) => onFieldChanged('website'),
          ),
          SizedBox(height: 2.h),
          _buildTextField(
            controller: addressController,
            label: 'Address',
            hint: 'Enter your business address',
            icon: 'location_on',
            maxLines: 2,
            onChanged: (value) => onFieldChanged('address'),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String icon,
    TextInputType? keyboardType,
    bool isRequired = false,
    int maxLines = 1,
    Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            if (isRequired)
              Text(
                ' *',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.error,
                ),
              ),
          ],
        ),
        SizedBox(height: 0.5.h),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: icon,
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: AppTheme.lightTheme.colorScheme.outline,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: AppTheme.lightTheme.colorScheme.primary,
                width: 2,
              ),
            ),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
          ),
          validator: isRequired
              ? (value) {
                  if (value == null || value.trim().isEmpty) {
                    return '$label is required';
                  }
                  if (label == 'Email Address' && !_isValidEmail(value)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                }
              : (value) {
                  if (label == 'Email Address' &&
                      value != null &&
                      value.isNotEmpty &&
                      !_isValidEmail(value)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
        ),
      ],
    );
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}
