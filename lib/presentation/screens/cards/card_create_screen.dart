import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:uuid/uuid.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../../core/providers/app_provider.dart';
import '../../../core/models/card_model.dart';
import '../../../utils/helpers.dart';

class CardCreateScreen extends StatefulWidget {
  const CardCreateScreen({super.key});

  @override
  State<CardCreateScreen> createState() => _CardCreateScreenState();
}

class _CardCreateScreenState extends State<CardCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _titleController = TextEditingController();
  final _companyController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _websiteController = TextEditingController();
  
  File? _avatarImage;
  final ImagePicker _picker = ImagePicker();
  
  String _selectedTemplate = 'modern';
  CardColors _cardColors = const CardColors();
  List<SocialLink> _socialLinks = [];
  List<CustomField> _customFields = [];
  
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _titleController.dispose();
    _companyController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );
      
      if (image != null) {
        setState(() {
          _avatarImage = File(image.path);
        });
      }
    } catch (e) {
      showCustomSnackBar(context, 'فشل في تحديد الصورة', isError: true);
    }
  }

  void _addSocialLink() {
    setState(() {
      _socialLinks.add(
        SocialLink(
          id: const Uuid().v4(),
          platform: 'instagram',
          url: '',
        ),
      );
    });
  }

  void _removeSocialLink(int index) {
    setState(() {
      _socialLinks.removeAt(index);
    });
  }

  void _addCustomField() {
    setState(() {
      _customFields.add(
        CustomField(
          id: const Uuid().v4(),
          label: '',
          value: '',
          type: 'text',
        ),
      );
    });
  }

  void _removeCustomField(int index) {
    setState(() {
      _customFields.removeAt(index);
    });
  }

  Future<void> _saveCard() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final appProvider = Provider.of<AppProvider>(context, listen: false);
      
      final card = CardModel(
        id: const Uuid().v4(),
        name: _nameController.text.trim(),
        title: _titleController.text.trim(),
        company: _companyController.text.trim().isEmpty ? null : _companyController.text.trim(),
        phone: _phoneController.text.trim().isEmpty ? null : _phoneController.text.trim(),
        email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
        website: _websiteController.text.trim().isEmpty ? null : _websiteController.text.trim(),
        avatar: _avatarImage?.path, // في التطبيق الحقيقي سيتم رفع الصورة للسيرفر
        colors: _cardColors,
        socialLinks: _socialLinks.where((link) => link.url.isNotEmpty).toList(),
        customFields: _customFields.where((field) => field.label.isNotEmpty && field.value.isNotEmpty).toList(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await appProvider.addCard(card);
      
      if (mounted) {
        showCustomSnackBar(context, 'تم إنشاء البطاقة بنجاح!');
        context.go('/cards');
      }
    } catch (e) {
      if (mounted) {
        showCustomSnackBar(context, 'فشل في إنشاء البطاقة: ${e.toString()}', isError: true);
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء بطاقة جديدة'),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _saveCard,
            child: _isLoading
                ? SizedBox(
                    width: 4.w,
                    height: 4.w,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('حفظ'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar Section
              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 30.w,
                        height: 30.w,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: _avatarImage != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Image.file(
                                  _avatarImage!,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_a_photo,
                                    size: 8.w,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                  SizedBox(height: 1.h),
                                  Text(
                                    'إضافة صورة',
                                    style: TextStyle(
                                      fontSize: 3.w,
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'اضغط لإضافة صورة شخصية',
                      style: TextStyle(
                        fontSize: 3.w,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 4.h),
              
              // Basic Information
              Text(
                'المعلومات الأساسية',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              SizedBox(height: 3.h),
              
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'الاسم الكامل *',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'الاسم مطلوب';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 3.h),
              
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'المسمى الوظيفي *',
                  prefixIcon: Icon(Icons.work),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'المسمى الوظيفي مطلوب';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 3.h),
              
              TextFormField(
                controller: _companyController,
                decoration: const InputDecoration(
                  labelText: 'الشركة',
                  prefixIcon: Icon(Icons.business),
                ),
              ),
              
              SizedBox(height: 4.h),
              
              // Contact Information
              Text(
                'معلومات الاتصال',
                style: TextStyle(
                  fontSize: 5.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              SizedBox(height: 3.h),
              
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'رقم الهاتف',
                  prefixIcon: Icon(Icons.phone),
                ),
                validator: (value) {
                  if (value != null && value.isNotEmpty && !isValidPhone(value)) {
                    return 'رقم الهاتف غير صحيح';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 3.h),
              
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'البريد الإلكتروني',
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value != null && value.isNotEmpty && !isValidEmail(value)) {
                    return 'البريد الإلكتروني غير صحيح';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 3.h),
              
              TextFormField(
                controller: _websiteController,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: 'الموقع الإلكتروني',
                  prefixIcon: Icon(Icons.language),
                ),
              ),
              
              SizedBox(height: 4.h),
              
              // Social Links
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'روابط التواصل الاجتماعي',
                    style: TextStyle(
                      fontSize: 5.w,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: _addSocialLink,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              
              SizedBox(height: 2.h),
              
              ..._socialLinks.asMap().entries.map((entry) {
                final index = entry.key;
                final link = entry.value;
                
                return Container(
                  margin: EdgeInsets.only(bottom: 2.h),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: DropdownButtonFormField<String>(
                          value: link.platform,
                          decoration: const InputDecoration(
                            labelText: 'المنصة',
                          ),
                          items: const [
                            DropdownMenuItem(value: 'instagram', child: Text('Instagram')),
                            DropdownMenuItem(value: 'facebook', child: Text('Facebook')),
                            DropdownMenuItem(value: 'twitter', child: Text('Twitter')),
                            DropdownMenuItem(value: 'linkedin', child: Text('LinkedIn')),
                            DropdownMenuItem(value: 'youtube', child: Text('YouTube')),
                            DropdownMenuItem(value: 'tiktok', child: Text('TikTok')),
                            DropdownMenuItem(value: 'snapchat', child: Text('Snapchat')),
                            DropdownMenuItem(value: 'whatsapp', child: Text('WhatsApp')),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _socialLinks[index] = SocialLink(
                                id: link.id,
                                platform: value!,
                                url: link.url,
                              );
                            });
                          },
                        ),
                      ),
                      
                      SizedBox(width: 2.w),
                      
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          initialValue: link.url,
                          decoration: const InputDecoration(
                            labelText: 'الرابط',
                          ),
                          onChanged: (value) {
                            _socialLinks[index] = SocialLink(
                              id: link.id,
                              platform: link.platform,
                              url: value,
                            );
                          },
                        ),
                      ),
                      
                      IconButton(
                        onPressed: () => _removeSocialLink(index),
                        icon: const Icon(Icons.remove_circle, color: Colors.red),
                      ),
                    ],
                  ),
                );
              }),
              
              SizedBox(height: 4.h),
              
              // Custom Fields
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'حقول إضافية',
                    style: TextStyle(
                      fontSize: 5.w,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: _addCustomField,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              
              SizedBox(height: 2.h),
              
              ..._customFields.asMap().entries.map((entry) {
                final index = entry.key;
                final field = entry.value;
                
                return Container(
                  margin: EdgeInsets.only(bottom: 2.h),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          initialValue: field.label,
                          decoration: const InputDecoration(
                            labelText: 'التسمية',
                          ),
                          onChanged: (value) {
                            _customFields[index] = CustomField(
                              id: field.id,
                              label: value,
                              value: field.value,
                              type: field.type,
                            );
                          },
                        ),
                      ),
                      
                      SizedBox(width: 2.w),
                      
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          initialValue: field.value,
                          decoration: const InputDecoration(
                            labelText: 'القيمة',
                          ),
                          onChanged: (value) {
                            _customFields[index] = CustomField(
                              id: field.id,
                              label: field.label,
                              value: value,
                              type: field.type,
                            );
                          },
                        ),
                      ),
                      
                      IconButton(
                        onPressed: () => _removeCustomField(index),
                        icon: const Icon(Icons.remove_circle, color: Colors.red),
                      ),
                    ],
                  ),
                );
              }),
              
              SizedBox(height: 6.h),
              
              // Save Button
              SizedBox(
                width: double.infinity,
                height: 7.h,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveCard,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          'إنشاء البطاقة',
                          style: TextStyle(
                            fontSize: 4.5.w,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              
              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }
}
