import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:share_plus/share_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/providers/app_provider.dart';
import '../../../core/models/card_model.dart';
import '../../../utils/helpers.dart';

class CardViewScreen extends StatefulWidget {
  final String cardId;
  
  const CardViewScreen({super.key, required this.cardId});

  @override
  State<CardViewScreen> createState() => _CardViewScreenState();
}

class _CardViewScreenState extends State<CardViewScreen> {
  CardModel? _card;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCard();
  }

  void _loadCard() {
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    final card = appProvider.cards.where((c) => c.id == widget.cardId).firstOrNull;
    
    setState(() {
      _card = card;
      _isLoading = false;
    });
  }

  Future<void> _shareCard() async {
    if (_card == null) return;
    
    final shareText = '''
🎴 بطاقة ${_card!.name}
${_card!.title}
${_card!.company ?? ''}

📱 ${_card!.phone ?? ''}
📧 ${_card!.email ?? ''}
🌐 ${_card!.website ?? ''}

مشاهدة البطاقة: https://mazyone.app/card/${_card!.id}
''';

    await Share.share(shareText, subject: 'بطاقة ${_card!.name}');
  }

  Future<void> _copyToClipboard() async {
    if (_card == null) return;
    
    await Clipboard.setData(
      ClipboardData(text: 'https://mazyone.app/card/${_card!.id}'),
    );
    
    if (mounted) {
      showCustomSnackBar(context, 'تم نسخ رابط البطاقة');
    }
  }

  Future<void> _launchUrl(String url) async {
    try {
      if (!url.startsWith('http://') && !url.startsWith('https://')) {
        url = 'https://$url';
      }
      
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        throw 'Could not launch $url';
      }
    } catch (e) {
      if (mounted) {
        showCustomSnackBar(context, 'لا يمكن فتح الرابط', isError: true);
      }
    }
  }

  Future<void> _toggleCardStatus() async {
    if (_card == null) return;
    
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    final updatedCard = _card!.copyWith(isActive: !_card!.isActive);
    
    await appProvider.updateCard(updatedCard);
    
    setState(() {
      _card = updatedCard;
    });
    
    if (mounted) {
      showCustomSnackBar(
        context, 
        _card!.isActive ? 'تم تفعيل البطاقة' : 'تم إيقاف البطاقة'
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_card == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('البطاقة غير موجودة')),
        body: const Center(
          child: Text('لم يتم العثور على البطاقة'),
        ),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Card Preview
          SliverAppBar(
            expandedHeight: 50.h,
            pinned: true,
            backgroundColor: hexToColor(_card!.colors.primary),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      hexToColor(_card!.colors.primary),
                      hexToColor(_card!.colors.primary).withOpacity(0.8),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(6.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Avatar
                        Container(
                          width: 25.w,
                          height: 25.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: _card!.avatar != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.asset(
                                    _card!.avatar!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => _buildInitialAvatar(),
                                  ),
                                )
                              : _buildInitialAvatar(),
                        ),
                        
                        SizedBox(height: 3.h),
                        
                        // Name and Title
                        Text(
                          _card!.name,
                          style: TextStyle(
                            fontSize: 6.w,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        SizedBox(height: 1.h),
                        
                        Text(
                          _card!.title,
                          style: TextStyle(
                            fontSize: 4.w,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        if (_card!.company != null) ...[
                          SizedBox(height: 1.h),
                          Text(
                            _card!.company!,
                            style: TextStyle(
                              fontSize: 3.5.w,
                              color: Colors.white.withOpacity(0.8),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: _shareCard,
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                onSelected: (value) {
                  switch (value) {
                    case 'edit':
                      // TODO: Navigate to edit screen
                      showCustomSnackBar(context, 'ميزة التعديل قيد التطوير');
                      break;
                    case 'toggle':
                      _toggleCardStatus();
                      break;
                    case 'delete':
                      _showDeleteDialog();
                      break;
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'edit', child: Text('تعديل')),
                  PopupMenuItem(
                    value: 'toggle',
                    child: Text(_card!.isActive ? 'إيقاف' : 'تفعيل'),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text('حذف', style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
            ],
          ),
          
          // Card Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: _card!.isActive 
                          ? Colors.green.withOpacity(0.1)
                          : Colors.grey.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _card!.isActive 
                            ? Colors.green.withOpacity(0.3)
                            : Colors.grey.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _card!.isActive ? Icons.check_circle : Icons.pause_circle,
                          color: _card!.isActive ? Colors.green : Colors.grey,
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          _card!.isActive ? 'البطاقة نشطة' : 'البطاقة متوقفة',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: _card!.isActive ? Colors.green.shade700 : Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 4.h),
                  
                  // Statistics
                  _buildStatsSection(),
                  
                  SizedBox(height: 4.h),
                  
                  // Contact Information
                  if (_hasContactInfo()) ...[
                    _buildSectionTitle('معلومات الاتصال', Icons.contact_phone),
                    SizedBox(height: 2.h),
                    _buildContactInfo(),
                    SizedBox(height: 4.h),
                  ],
                  
                  // Social Links
                  if (_card!.socialLinks.isNotEmpty) ...[
                    _buildSectionTitle('وسائل التواصل الاجتماعي', Icons.share),
                    SizedBox(height: 2.h),
                    _buildSocialLinks(),
                    SizedBox(height: 4.h),
                  ],
                  
                  // Custom Fields
                  if (_card!.customFields.isNotEmpty) ...[
                    _buildSectionTitle('معلومات إضافية', Icons.info_outline),
                    SizedBox(height: 2.h),
                    _buildCustomFields(),
                    SizedBox(height: 4.h),
                  ],
                  
                  // QR Code
                  _buildSectionTitle('رمز QR', Icons.qr_code),
                  SizedBox(height: 2.h),
                  _buildQRCode(),
                  
                  SizedBox(height: 4.h),
                  
                  // Action Buttons
                  _buildActionButtons(),
                  
                  SizedBox(height: 6.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInitialAvatar() {
    return Center(
      child: Text(
        _card!.name.isNotEmpty ? _card!.name[0].toUpperCase() : 'M',
        style: TextStyle(
          color: hexToColor(_card!.colors.primary),
          fontSize: 10.w,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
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
    );
  }

  Widget _buildStatsSection() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            Icons.visibility,
            formatNumber(_card!.views),
            'مشاهدة',
            Colors.blue,
          ),
          _buildStatItem(
            Icons.share,
            formatNumber(_card!.shares),
            'مشاركة',
            Colors.green,
          ),
          _buildStatItem(
            Icons.touch_app,
            formatNumber(_card!.clicks),
            'نقرة',
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 6.w),
        SizedBox(height: 1.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 4.w,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 3.w,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  bool _hasContactInfo() {
    return (_card!.phone != null && _card!.phone!.isNotEmpty) ||
           (_card!.email != null && _card!.email!.isNotEmpty) ||
           (_card!.website != null && _card!.website!.isNotEmpty);
  }

  Widget _buildContactInfo() {
    return Column(
      children: [
        if (_card!.phone != null && _card!.phone!.isNotEmpty)
          _buildContactItem(
            Icons.phone,
            'الهاتف',
            _card!.phone!,
            () => _launchUrl('tel:${_card!.phone}'),
          ),
        
        if (_card!.email != null && _card!.email!.isNotEmpty)
          _buildContactItem(
            Icons.email,
            'البريد الإلكتروني',
            _card!.email!,
            () => _launchUrl('mailto:${_card!.email}'),
          ),
        
        if (_card!.website != null && _card!.website!.isNotEmpty)
          _buildContactItem(
            Icons.language,
            'الموقع الإلكتروني',
            _card!.website!,
            () => _launchUrl(_card!.website!),
          ),
      ],
    );
  }

  Widget _buildContactItem(IconData icon, String label, String value, VoidCallback onTap) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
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
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 3.w,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 4.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 4.w,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLinks() {
    return Wrap(
      spacing: 3.w,
      runSpacing: 2.h,
      children: _card!.socialLinks.map((link) {
        return GestureDetector(
          onTap: () => _launchUrl(link.url),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: _getSocialColor(link.platform).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _getSocialColor(link.platform).withOpacity(0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _getSocialIcon(link.platform),
                  color: _getSocialColor(link.platform),
                  size: 5.w,
                ),
                SizedBox(width: 2.w),
                Text(
                  _getSocialName(link.platform),
                  style: TextStyle(
                    fontSize: 3.5.w,
                    fontWeight: FontWeight.w600,
                    color: _getSocialColor(link.platform),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCustomFields() {
    return Column(
      children: _card!.customFields.map((field) {
        return Container(
          margin: EdgeInsets.only(bottom: 2.h),
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  field.label,
                  style: TextStyle(
                    fontSize: 3.w,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  field.value,
                  style: TextStyle(
                    fontSize: 4.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildQRCode() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(6.w),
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
      child: Column(
        children: [
          QrImageView(
            data: 'https://mazyone.app/card/${_card!.id}',
            version: QrVersions.auto,
            size: 50.w,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          SizedBox(height: 2.h),
          Text(
            'امسح الرمز لعرض البطاقة',
            style: TextStyle(
              fontSize: 3.w,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _shareCard,
                icon: const Icon(Icons.share),
                label: const Text('مشاركة'),
              ),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _copyToClipboard,
                icon: const Icon(Icons.copy),
                label: const Text('نسخ الرابط'),
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _toggleCardStatus,
            icon: Icon(_card!.isActive ? Icons.pause : Icons.play_arrow),
            label: Text(_card!.isActive ? 'إيقاف البطاقة' : 'تفعيل البطاقة'),
            style: ElevatedButton.styleFrom(
              backgroundColor: _card!.isActive ? Colors.orange : Colors.green,
            ),
          ),
        ),
      ],
    );
  }

  Color _getSocialColor(String platform) {
    switch (platform) {
      case 'instagram': return const Color(0xFFE4405F);
      case 'facebook': return const Color(0xFF1877F2);
      case 'twitter': return const Color(0xFF1DA1F2);
      case 'linkedin': return const Color(0xFF0A66C2);
      case 'youtube': return const Color(0xFFFF0000);
      case 'tiktok': return const Color(0xFF000000);
      case 'snapchat': return const Color(0xFFFFFC00);
      case 'whatsapp': return const Color(0xFF25D366);
      default: return Theme.of(context).colorScheme.primary;
    }
  }

  IconData _getSocialIcon(String platform) {
    switch (platform) {
      case 'instagram': return Icons.camera_alt;
      case 'facebook': return Icons.facebook;
      case 'twitter': return Icons.alternate_email;
      case 'linkedin': return Icons.work;
      case 'youtube': return Icons.video_library;
      case 'tiktok': return Icons.music_note;
      case 'snapchat': return Icons.camera;
      case 'whatsapp': return Icons.message;
      default: return Icons.link;
    }
  }

  String _getSocialName(String platform) {
    switch (platform) {
      case 'instagram': return 'Instagram';
      case 'facebook': return 'Facebook';
      case 'twitter': return 'Twitter';
      case 'linkedin': return 'LinkedIn';
      case 'youtube': return 'YouTube';
      case 'tiktok': return 'TikTok';
      case 'snapchat': return 'Snapchat';
      case 'whatsapp': return 'WhatsApp';
      default: return platform;
    }
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف البطاقة'),
        content: const Text('هل أنت متأكد من حذف هذه البطاقة؟ لا يمكن التراجع عن هذا الإجراء.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final appProvider = Provider.of<AppProvider>(context, listen: false);
              await appProvider.deleteCard(widget.cardId);
              if (mounted) {
                showCustomSnackBar(context, 'تم حذف البطاقة');
                context.go('/cards');
              }
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
