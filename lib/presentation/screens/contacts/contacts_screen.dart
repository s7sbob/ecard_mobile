import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/providers/app_provider.dart';
import '../../../core/models/contact_model.dart';
import '../../../utils/helpers.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  String _searchTerm = '';
  String _selectedSource = 'all';
  String _sortBy = 'recent';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('جهات الاتصال'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _showSearchDialog,
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                _sortBy = value;
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'recent', child: Text('الأحدث')),
              const PopupMenuItem(value: 'name', child: Text('حسب الاسم')),
              const PopupMenuItem(value: 'company', child: Text('حسب الشركة')),
              const PopupMenuItem(value: 'interaction', child: Text('الأكثر تفاعلاً')),
            ],
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, _) {
          final allContacts = appProvider.contacts;
          final filteredContacts = _filterAndSortContacts(allContacts);

          return Column(
            children: [
              // Stats and Filters
              Container(
                margin: EdgeInsets.all(4.w),
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    // Stats Row
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'إجمالي جهات الاتصال',
                            allContacts.length.toString(),
                            Icons.people,
                            Colors.blue,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: _buildStatCard(
                            'هذا الشهر',
                            _getThisMonthCount(allContacts).toString(),
                            Icons.trending_up,
                            Colors.green,
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 3.h),
                    
                    // Source Filter
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterChip('الكل', 'all'),
                          _buildFilterChip('من البطاقة', 'card'),
                          _buildFilterChip('من QR', 'qr'),
                          _buildFilterChip('يدوي', 'manual'),
                          _buildFilterChip('مستورد', 'import'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Contacts List
              Expanded(
                child: filteredContacts.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        itemCount: filteredContacts.length,
                        itemBuilder: (context, index) {
                          final contact = filteredContacts[index];
                          return _buildContactCard(contact);
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddContactDialog,
        icon: const Icon(Icons.person_add),
        label: const Text('إضافة جهة اتصال'),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 6.w),
          SizedBox(height: 1.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 5.w,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 2.5.w,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedSource == value;
    
    return Container(
      margin: EdgeInsets.only(left: 2.w),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedSource = value;
          });
        },
        selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
        checkmarkColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  Widget _buildContactCard(ContactModel contact) {
    return Container(
      margin: EdgeInsets.only(bottom: 3.w),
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
      child: InkWell(
        onTap: () => _showContactDetails(contact),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 15.w,
                height: 15.w,
                decoration: BoxDecoration(
                  color: _getSourceColor(contact.source),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: contact.avatar != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          contact.avatar!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _buildInitialAvatar(contact),
                        ),
                      )
                    : _buildInitialAvatar(contact),
              ),
              
              SizedBox(width: 4.w),
              
              // Contact Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.name,
                      style: TextStyle(
                        fontSize: 4.w,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    SizedBox(height: 0.5.h),
                    
                    if (contact.position != null && contact.company != null)
                      Text(
                        '${contact.position} في ${contact.company}',
                        style: TextStyle(
                          fontSize: 3.w,
                          color: Colors.grey.shade600,
                        ),
                      )
                    else if (contact.position != null)
                      Text(
                        contact.position!,
                        style: TextStyle(
                          fontSize: 3.w,
                          color: Colors.grey.shade600,
                        ),
                      )
                    else if (contact.company != null)
                      Text(
                        contact.company!,
                        style: TextStyle(
                          fontSize: 3.w,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    
                    SizedBox(height: 1.h),
                    
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.w),
                          decoration: BoxDecoration(
                            color: _getSourceColor(contact.source).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            contact.sourceDisplayName,
                            style: TextStyle(
                              fontSize: 2.5.w,
                              fontWeight: FontWeight.w600,
                              color: _getSourceColor(contact.source),
                            ),
                          ),
                        ),
                        
                        SizedBox(width: 2.w),
                        
                        Text(
                          timeAgo(contact.createdAt),
                          style: TextStyle(
                            fontSize: 2.5.w,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Actions
              Column(
                children: [
                  if (contact.phone != null && contact.phone!.isNotEmpty)
                    IconButton(
                      onPressed: () => _launchUrl('tel:${contact.phone}'),
                      icon: Icon(
                        Icons.phone,
                        color: Colors.green,
                        size: 5.w,
                      ),
                    ),
                  
                  if (contact.email != null && contact.email!.isNotEmpty)
                    IconButton(
                      onPressed: () => _launchUrl('mailto:${contact.email}'),
                      icon: Icon(
                        Icons.email,
                        color: Colors.blue,
                        size: 5.w,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInitialAvatar(ContactModel contact) {
    return Center(
      child: Text(
        contact.name.isNotEmpty ? contact.name[0].toUpperCase() : 'C',
        style: TextStyle(
          color: Colors.white,
          fontSize: 6.w,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 20.w,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
          ),
          SizedBox(height: 3.h),
          Text(
            'لا توجد جهات اتصال',
            style: TextStyle(
              fontSize: 5.w,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'ابدأ بإضافة جهات الاتصال لإدارتها بسهولة',
            style: TextStyle(
              fontSize: 3.5.w,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          ElevatedButton.icon(
            onPressed: _showAddContactDialog,
            icon: const Icon(Icons.person_add),
            label: const Text('إضافة جهة اتصال'),
          ),
        ],
      ),
    );
  }

  List<ContactModel> _filterAndSortContacts(List<ContactModel> contacts) {
    var filtered = contacts.where((contact) {
      final matchesSearch = _searchTerm.isEmpty || 
                           contact.matchesSearch(_searchTerm);
      final matchesSource = _selectedSource == 'all' || 
                           contact.source == _selectedSource;
      return matchesSearch && matchesSource;
    }).toList();

    // Sort contacts
    filtered.sort((a, b) {
      switch (_sortBy) {
        case 'name':
          return a.name.compareTo(b.name);
        case 'company':
          return (a.company ?? '').compareTo(b.company ?? '');
        case 'interaction':
          return b.interactionCount.compareTo(a.interactionCount);
        case 'recent':
        default:
          return b.createdAt.compareTo(a.createdAt);
      }
    });

    return filtered;
  }

  int _getThisMonthCount(List<ContactModel> contacts) {
    final now = DateTime.now();
    final thisMonth = DateTime(now.year, now.month);
    
    return contacts.where((contact) =>
        contact.createdAt.isAfter(thisMonth)).length;
  }

  Color _getSourceColor(String source) {
    switch (source) {
      case 'card': return Colors.blue;
      case 'qr': return Colors.purple;
      case 'nfc': return Colors.green;
      case 'manual': return Colors.orange;
      case 'import': return Colors.teal;
      case 'scan': return Colors.red;
      default: return Colors.grey;
    }
  }

  Future<void> _launchUrl(String url) async {
    try {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    } catch (e) {
      showCustomSnackBar(context, 'لا يمكن فتح الرابط', isError: true);
    }
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('البحث في جهات الاتصال'),
        content: TextField(
          onChanged: (value) {
            setState(() {
              _searchTerm = value;
            });
          },
          decoration: const InputDecoration(
            hintText: 'اكتب للبحث...',
            prefixIcon: Icon(Icons.search),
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

  void _showAddContactDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();
    final companyController = TextEditingController();
    final positionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إضافة جهة اتصال جديدة'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'الاسم *',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'رقم الهاتف',
                  prefixIcon: Icon(Icons.phone),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'البريد الإلكتروني',
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: companyController,
                decoration: const InputDecoration(
                  labelText: 'الشركة',
                  prefixIcon: Icon(Icons.business),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: positionController,
                decoration: const InputDecoration(
                  labelText: 'المنصب',
                  prefixIcon: Icon(Icons.work),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (nameController.text.trim().isEmpty) {
                showCustomSnackBar(context, 'الاسم مطلوب', isError: true);
                return;
              }

              final contact = ContactModel(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: nameController.text.trim(),
                phone: phoneController.text.trim().isEmpty ? null : phoneController.text.trim(),
                email: emailController.text.trim().isEmpty ? null : emailController.text.trim(),
                company: companyController.text.trim().isEmpty ? null : companyController.text.trim(),
                position: positionController.text.trim().isEmpty ? null : positionController.text.trim(),
                source: 'manual',
                createdAt: DateTime.now(),
                updatedAt: DateTime.now(),
              );

              final appProvider = Provider.of<AppProvider>(context, listen: false);
              await appProvider.addContact(contact);

              Navigator.pop(context);
              showCustomSnackBar(context, 'تم إضافة جهة الاتصال بنجاح');
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }

  void _showContactDetails(ContactModel contact) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 12.w,
                  height: 1.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              
              SizedBox(height: 3.h),
              
              // Contact Header
              Row(
                children: [
                  Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      color: _getSourceColor(contact.source),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: contact.avatar != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              contact.avatar!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => _buildInitialAvatar(contact),
                            ),
                          )
                        : _buildInitialAvatar(contact),
                  ),
                  
                  SizedBox(width: 4.w),
                  
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          contact.name,
                          style: TextStyle(
                            fontSize: 5.w,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                        if (contact.position != null)
                          Text(
                            contact.position!,
                            style: TextStyle(
                              fontSize: 3.5.w,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        
                        if (contact.company != null)
                          Text(
                            contact.company!,
                            style: TextStyle(
                              fontSize: 3.w,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        
                        SizedBox(height: 1.h),
                        
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.w),
                          decoration: BoxDecoration(
                            color: _getSourceColor(contact.source).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            contact.sourceDisplayName,
                            style: TextStyle(
                              fontSize: 2.5.w,
                              fontWeight: FontWeight.w600,
                              color: _getSourceColor(contact.source),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 4.h),
              
              // Contact Actions
              Row(
                children: [
                  if (contact.phone != null && contact.phone!.isNotEmpty)
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _launchUrl('tel:${contact.phone}'),
                        icon: const Icon(Icons.phone),
                        label: const Text('اتصال'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      ),
                    ),
                  
                  if (contact.phone != null && contact.email != null) 
                    SizedBox(width: 2.w),
                  
                  if (contact.email != null && contact.email!.isNotEmpty)
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _launchUrl('mailto:${contact.email}'),
                        icon: const Icon(Icons.email),
                        label: const Text('إيميل'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                      ),
                    ),
                ],
              ),
              
              SizedBox(height: 3.h),
              
              // Contact Details
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    if (contact.email != null)
                      _buildDetailItem('البريد الإلكتروني', contact.email!, Icons.email),
                    
                    if (contact.phone != null)
                      _buildDetailItem('الهاتف', contact.phone!, Icons.phone),
                    
                    _buildDetailItem('المصدر', contact.sourceDisplayName, Icons.source),
                    _buildDetailItem('تاريخ الإضافة', timeAgo(contact.createdAt), Icons.calendar_today),
                    _buildDetailItem('عدد التفاعلات', contact.interactionCount.toString(), Icons.bar_chart),
                    
                    if (contact.notes != null && contact.notes!.isNotEmpty)
                      _buildDetailItem('ملاحظات', contact.notes!, Icons.note),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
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
          Icon(icon, size: 5.w, color: Theme.of(context).colorScheme.primary),
          SizedBox(width: 3.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 3.w,
                  color: Colors.grey.shade600,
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
        ],
      ),
    );
  }
}
