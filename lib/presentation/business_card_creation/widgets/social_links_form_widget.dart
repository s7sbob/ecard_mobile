import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SocialLinksFormWidget extends StatelessWidget {
  final TextEditingController linkedinController;
  final TextEditingController twitterController;
  final TextEditingController instagramController;
  final TextEditingController facebookController;
  final Function(String) onFieldChanged;

  const SocialLinksFormWidget({
    Key? key,
    required this.linkedinController,
    required this.twitterController,
    required this.instagramController,
    required this.facebookController,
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
                iconName: 'share',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                'Social Media Links',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          _buildSocialField(
            controller: linkedinController,
            label: 'LinkedIn',
            hint: 'linkedin.com/in/yourprofile',
            icon: 'business_center',
            color: const Color(0xFF0077B5),
            onChanged: (value) => onFieldChanged('linkedin'),
          ),
          SizedBox(height: 2.h),
          _buildSocialField(
            controller: twitterController,
            label: 'Twitter',
            hint: 'twitter.com/yourusername',
            icon: 'alternate_email',
            color: const Color(0xFF1DA1F2),
            onChanged: (value) => onFieldChanged('twitter'),
          ),
          SizedBox(height: 2.h),
          _buildSocialField(
            controller: instagramController,
            label: 'Instagram',
            hint: 'instagram.com/yourusername',
            icon: 'camera_alt',
            color: const Color(0xFFE4405F),
            onChanged: (value) => onFieldChanged('instagram'),
          ),
          SizedBox(height: 2.h),
          _buildSocialField(
            controller: facebookController,
            label: 'Facebook',
            hint: 'facebook.com/yourprofile',
            icon: 'facebook',
            color: const Color(0xFF1877F2),
            onChanged: (value) => onFieldChanged('facebook'),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String icon,
    required Color color,
    Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIconWidget(
              iconName: icon,
              color: color,
              size: 16,
            ),
            SizedBox(width: 2.w),
            Text(
              label,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
        SizedBox(height: 0.5.h),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.url,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'link',
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: color.withValues(alpha: 0.3),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: color.withValues(alpha: 0.2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: color,
                width: 2,
              ),
            ),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
          ),
          validator: (value) {
            if (value != null && value.isNotEmpty && !_isValidUrl(value)) {
              return 'Please enter a valid URL';
            }
            return null;
          },
        ),
      ],
    );
  }

  bool _isValidUrl(String url) {
    try {
      Uri.parse(url);
      return url.contains('.') &&
          (url.startsWith('http') || !url.contains(' '));
    } catch (e) {
      return false;
    }
  }
}
