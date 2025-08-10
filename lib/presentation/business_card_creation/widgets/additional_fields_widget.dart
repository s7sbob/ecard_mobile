import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AdditionalFieldsWidget extends StatefulWidget {
  final Map<String, String> additionalFields;
  final Function(Map<String, String>) onFieldsChanged;

  const AdditionalFieldsWidget({
    Key? key,
    required this.additionalFields,
    required this.onFieldsChanged,
  }) : super(key: key);

  @override
  State<AdditionalFieldsWidget> createState() => _AdditionalFieldsWidgetState();
}

class _AdditionalFieldsWidgetState extends State<AdditionalFieldsWidget> {
  final List<Map<String, TextEditingController>> _fieldControllers = [];

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  @override
  void dispose() {
    for (var controllerMap in _fieldControllers) {
      controllerMap['label']?.dispose();
      controllerMap['value']?.dispose();
    }
    super.dispose();
  }

  void _initializeControllers() {
    widget.additionalFields.forEach((label, value) {
      _fieldControllers.add({
        'label': TextEditingController(text: label),
        'value': TextEditingController(text: value),
      });
    });
  }

  void _addNewField() {
    setState(() {
      _fieldControllers.add({
        'label': TextEditingController(),
        'value': TextEditingController(),
      });
    });
  }

  void _removeField(int index) {
    if (_fieldControllers.length > index) {
      _fieldControllers[index]['label']?.dispose();
      _fieldControllers[index]['value']?.dispose();
      setState(() {
        _fieldControllers.removeAt(index);
      });
      _updateFields();
    }
  }

  void _updateFields() {
    final Map<String, String> updatedFields = {};
    for (var controllerMap in _fieldControllers) {
      final label = controllerMap['label']?.text.trim() ?? '';
      final value = controllerMap['value']?.text.trim() ?? '';
      if (label.isNotEmpty && value.isNotEmpty) {
        updatedFields[label] = value;
      }
    }
    widget.onFieldsChanged(updatedFields);
  }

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
                iconName: 'add_box',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                'Additional Fields',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: _addNewField,
                icon: CustomIconWidget(
                  iconName: 'add_circle',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                tooltip: 'Add new field',
              ),
            ],
          ),
          if (_fieldControllers.isEmpty) ...[
            SizedBox(height: 2.h),
            Center(
              child: Column(
                children: [
                  CustomIconWidget(
                    iconName: 'note_add',
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    size: 32,
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    'No additional fields added',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    'Tap + to add custom fields',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            SizedBox(height: 2.h),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _fieldControllers.length,
              separatorBuilder: (context, index) => SizedBox(height: 2.h),
              itemBuilder: (context, index) {
                return _buildCustomField(index);
              },
            ),
          ],
          SizedBox(height: 2.h),
          _buildPresetFields(),
        ],
      ),
    );
  }

  Widget _buildCustomField(int index) {
    final controllers = _fieldControllers[index];

    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controllers['label'],
                  decoration: InputDecoration(
                    labelText: 'Field Name',
                    hintText: 'e.g., Department, Skills',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                    isDense: true,
                  ),
                  onChanged: (_) => _updateFields(),
                ),
              ),
              SizedBox(width: 2.w),
              IconButton(
                onPressed: () => _removeField(index),
                icon: CustomIconWidget(
                  iconName: 'remove_circle',
                  color: AppTheme.lightTheme.colorScheme.error,
                  size: 20,
                ),
                tooltip: 'Remove field',
              ),
            ],
          ),
          SizedBox(height: 1.h),
          TextFormField(
            controller: controllers['value'],
            decoration: InputDecoration(
              labelText: 'Field Value',
              hintText: 'Enter the value',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              isDense: true,
            ),
            onChanged: (_) => _updateFields(),
          ),
        ],
      ),
    );
  }

  Widget _buildPresetFields() {
    final List<Map<String, String>> presetFields = [
      {'label': 'Department', 'icon': 'business_center'},
      {'label': 'Skills', 'icon': 'psychology'},
      {'label': 'Languages', 'icon': 'language'},
      {'label': 'Certifications', 'icon': 'verified'},
      {'label': 'Years of Experience', 'icon': 'timeline'},
      {'label': 'Education', 'icon': 'school'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Add Fields',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 1.h),
        Wrap(
          spacing: 2.w,
          runSpacing: 1.h,
          children: presetFields.map((field) {
            final isAlreadyAdded = _fieldControllers.any(
              (controller) => controller['label']?.text == field['label'],
            );

            return GestureDetector(
              onTap: isAlreadyAdded
                  ? null
                  : () => _addPresetField(field['label']!),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: isAlreadyAdded
                      ? AppTheme.lightTheme.colorScheme.surfaceContainerHighest
                      : AppTheme.lightTheme.colorScheme.primary
                          .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isAlreadyAdded
                        ? AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3)
                        : AppTheme.lightTheme.colorScheme.primary
                            .withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: field['icon']!,
                      color: isAlreadyAdded
                          ? AppTheme.lightTheme.colorScheme.onSurfaceVariant
                          : AppTheme.lightTheme.colorScheme.primary,
                      size: 14,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      field['label']!,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: isAlreadyAdded
                            ? AppTheme.lightTheme.colorScheme.onSurfaceVariant
                            : AppTheme.lightTheme.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (isAlreadyAdded) ...[
                      SizedBox(width: 1.w),
                      CustomIconWidget(
                        iconName: 'check',
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        size: 12,
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void _addPresetField(String label) {
    setState(() {
      _fieldControllers.add({
        'label': TextEditingController(text: label),
        'value': TextEditingController(),
      });
    });
  }
}
