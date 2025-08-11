import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/providers/app_provider.dart';
import '../../../utils/helpers.dart';

class QRGeneratorScreen extends StatefulWidget {
  const QRGeneratorScreen({super.key});

  @override
  State<QRGeneratorScreen> createState() => _QRGeneratorScreenState();
}

class _QRGeneratorScreenState extends State<QRGeneratorScreen> {
  final _textController = TextEditingController();
  String _qrData = '';
  String _selectedType = 'text';
  String? _selectedCardId;

  final Map<String, String> _qrTypes = {
    'text': 'نص',
    'url': 'رابط',
    'card': 'بطاقة',
    'email': 'إيميل',
    'phone': 'هاتف',
    'wifi': 'Wi-Fi',
    'vcard': 'جهة اتصال',
  };

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _generateQR() {
    String data = '';
    
    switch (_selectedType) {
      case 'text':
        data = _textController.text;
        break;
      case 'url':
        String url = _textController.text;
        if (!url.startsWith('http://') && !url.startsWith('https://')) {
          url = 'https://$url';
        }
        data = url;
        break;
      case 'card':
        if (_selectedCardId != null) {
          data = 'https://mazyone.app/card/$_selectedCardId';
        }
        break;
      case 'email':
        data = 'mailto:${_textController.text}';
        break;
      case 'phone':
        data = 'tel:${_textController.text}';
        break;
      case 'wifi':
        // Simple Wi-Fi format (in real app, you'd have separate fields)
        data = 'WIFI:T:WPA;S:${_textController.text};P:password;;';
        break;
      case 'vcard':
        data = '''BEGIN:VCARD
VERSION:3.0
FN:${_textController.text}
END:VCARD''';
        break;
    }

    if (data.isNotEmpty) {
      setState(() {
        _qrData = data;
      });
    } else {
      showCustomSnackBar(context, 'يرجى إدخال البيانات المطلوبة', isError: true);
    }
  }

  Future<void> _shareQR() async {
    if (_qrData.isNotEmpty) {
      await Share.share(_qrData, subject: 'QR Code من مزيون');
    }
  }

  Future<void> _copyQRData() async {
    if (_qrData.isNotEmpty) {
      await Clipboard.setData(ClipboardData(text: _qrData));
      showCustomSnackBar(context, 'تم نسخ البيانات');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مولد QR'),
        actions: [
          if (_qrData.isNotEmpty) ...[
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: _shareQR,
            ),
            IconButton(
              icon: const Icon(Icons.copy),
              onPressed: _copyQRData,
            ),
          ],
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // QR Type Selector
            Text(
              'اختر نوع QR',
              style: TextStyle(
                fontSize: 4.5.w,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 2.h),
            
            Wrap(
              spacing: 2.w,
              runSpacing: 1.h,
              children: _qrTypes.entries.map((entry) {
                final isSelected = _selectedType == entry.key;
                
                return FilterChip(
                  label: Text(entry.value),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _selectedType = entry.key;
                      _qrData = '';
                      _textController.clear();
                    });
                  },
                  selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                  checkmarkColor: Theme.of(context).colorScheme.primary,
                );
              }).toList(),
            ),
            
            SizedBox(height: 4.h),
            
            // Input Section
            _buildInputSection(),
            
            SizedBox(height: 4.h),
            
            // Generate Button
            SizedBox(
              width: double.infinity,
              height: 7.h,
              child: ElevatedButton.icon(
                onPressed: _generateQR,
                icon: const Icon(Icons.qr_code),
                label: Text(
                  'إنشاء QR',
                  style: TextStyle(
                    fontSize: 4.w,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 4.h),
            
            // QR Code Display
            if (_qrData.isNotEmpty) ...[
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(6.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: QrImageView(
                        data: _qrData,
                        version: QrVersions.auto,
                        size: 60.w,
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        errorCorrectionLevel: QrErrorCorrectLevel.H,
                      ),
                    ),
                    
                    SizedBox(height: 3.h),
                    
                    Text(
                      'امسح الرمز للوصول للمحتوى',
                      style: TextStyle(
                        fontSize: 3.5.w,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    
                    SizedBox(height: 2.h),
                    
                    // QR Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _shareQR,
                          icon: const Icon(Icons.share),
                          label: const Text('مشاركة'),
                        ),
                        
                        SizedBox(width: 4.w),
                        
                        OutlinedButton.icon(
                          onPressed: _copyQRData,
                          icon: const Icon(Icons.copy),
                          label: const Text('نسخ'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            
            SizedBox(height: 6.h),
            
            // QR History/Examples
            if (_qrData.isEmpty) _buildQRExamples(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputSection() {
    switch (_selectedType) {
      case 'card':
        return _buildCardSelector();
      case 'wifi':
        return _buildWiFiInputs();
      case 'vcard':
        return _buildVCardInputs();
      default:
        return _buildTextInput();
    }
  }

  Widget _buildTextInput() {
    String hintText = '';
    String labelText = '';
    TextInputType keyboardType = TextInputType.text;

    switch (_selectedType) {
      case 'url':
        hintText = 'https://example.com';
        labelText = 'الرابط';
        keyboardType = TextInputType.url;
        break;
      case 'email':
        hintText = 'example@domain.com';
        labelText = 'البريد الإلكتروني';
        keyboardType = TextInputType.emailAddress;
        break;
      case 'phone':
        hintText = '+966501234567';
        labelText = 'رقم الهاتف';
        keyboardType = TextInputType.phone;
        break;
      default:
        hintText = 'أدخل النص هنا';
        labelText = 'النص';
    }

    return TextField(
      controller: _textController,
      keyboardType: keyboardType,
      maxLines: _selectedType == 'text' ? 3 : 1,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildCardSelector() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, _) {
        final cards = appProvider.cards;
        
        if (cards.isEmpty) {
          return Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'لا توجد بطاقات متاحة. أنشئ بطاقة أولاً.',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 3.5.w,
              ),
              textAlign: TextAlign.center,
            ),
          );
        }

        return DropdownButtonFormField<String>(
          value: _selectedCardId,
          decoration: InputDecoration(
            labelText: 'اختر البطاقة',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: cards.map((card) {
            return DropdownMenuItem(
              value: card.id,
              child: Text('${card.name} - ${card.title}'),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedCardId = value;
            });
          },
        );
      },
    );
  }

  Widget _buildWiFiInputs() {
    return Column(
      children: [
        TextField(
          controller: _textController,
          decoration: InputDecoration(
            labelText: 'اسم الشبكة (SSID)',
            hintText: 'My WiFi Network',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        SizedBox(height: 2.h),
        TextField(
          decoration: InputDecoration(
            labelText: 'كلمة المرور',
            hintText: 'password123',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          obscureText: true,
        ),
      ],
    );
  }

  Widget _buildVCardInputs() {
    return TextField(
      controller: _textController,
      decoration: InputDecoration(
        labelText: 'الاسم الكامل',
        hintText: 'أحمد محمد السعيد',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildQRExamples() {
    final examples = [
      {
        'title': 'البطاقات الرقمية',
        'subtitle': 'مشاركة بطاقاتك بسهولة',
        'icon': Icons.credit_card,
        'color': Colors.blue,
      },
      {
        'title': 'الروابط',
        'subtitle': 'مشاركة المواقع والروابط',
        'icon': Icons.link,
        'color': Colors.green,
      },
      {
        'title': 'معلومات الاتصال',
        'subtitle': 'أرقام الهواتف والإيميلات',
        'icon': Icons.contact_phone,
        'color': Colors.orange,
      },
      {
        'title': 'شبكات Wi-Fi',
        'subtitle': 'مشاركة كلمات مرور الشبكات',
        'icon': Icons.wifi,
        'color': Colors.purple,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'أمثلة على استخدامات QR',
          style: TextStyle(
            fontSize: 4.5.w,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        SizedBox(height: 2.h),
        
        ...examples.map((example) {
          return Container(
            margin: EdgeInsets.only(bottom: 2.h),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: (example['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: (example['color'] as Color).withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: example['color'] as Color,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    example['icon'] as IconData,
                    color: Colors.white,
                    size: 5.w,
                  ),
                ),
                
                SizedBox(width: 4.w),
                
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        example['title'] as String,
                        style: TextStyle(
                          fontSize: 4.w,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        example['subtitle'] as String,
                        style: TextStyle(
                          fontSize: 3.w,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
