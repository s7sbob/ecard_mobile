import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../core/providers/app_provider.dart';
import '../../../utils/helpers.dart';

class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  String searchTerm = '';
  String filterStatus = 'all';
  String sortBy = 'created';
  String viewMode = 'grid';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('بطاقاتي'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // فتح البحث
            },
          ),
          IconButton(
            icon: Icon(viewMode == 'grid' ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                viewMode = viewMode == 'grid' ? 'list' : 'grid';
              });
            },
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, _) {
          final cards = appProvider.cards.where((card) {
            final matchesSearch = card.name.toLowerCase().contains(searchTerm.toLowerCase()) ||
                                 card.title.toLowerCase().contains(searchTerm.toLowerCase());
            final matchesFilter = filterStatus == 'all' || 
                                 (filterStatus == 'active' && card.isActive) ||
                                 (filterStatus == 'inactive' && !card.isActive);
            return matchesSearch && matchesFilter;
          }).toList();

          // Sort cards
          cards.sort((a, b) {
            switch (sortBy) {
              case 'name':
                return a.name.compareTo(b.name);
              case 'views':
                return b.views.compareTo(a.views);
              case 'created':
                return b.createdAt.compareTo(a.createdAt);
              default:
                return 0;
            }
          });

          return Column(
            children: [
              // Stats Overview
              Container(
                margin: EdgeInsets.all(4.w),
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        context,
                        'البطاقات',
                        cards.length.toString(),
                        Icons.credit_card,
                        Colors.blue,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: _buildStatCard(
                        context,
                        'المشاهدات',
                        formatNumber(cards.fold<int>(0, (sum, card) => sum + card.views)),
                        Icons.visibility,
                        Colors.green,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: _buildStatCard(
                        context,
                        'المشاركات',
                        formatNumber(cards.fold<int>(0, (sum, card) => sum + card.shares)),
                        Icons.share,
                        Colors.purple,
                      ),
                    ),
                  ],
                ),
              ),

              // Search and Filter
              Container(
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  children: [
                    // Search Bar
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'البحث في البطاقات...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      onChanged: (value) {
                        setState(() {
                          searchTerm = value;
                        });
                      },
                    ),
                    
                    SizedBox(height: 2.h),
                    
                    // Filters
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: filterStatus,
                            decoration: InputDecoration(
                              labelText: 'الحالة',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'all', child: Text('الكل')),
                              DropdownMenuItem(value: 'active', child: Text('نشطة')),
                              DropdownMenuItem(value: 'inactive', child: Text('غير نشطة')),
                            ],
                            onChanged: (value) {
                              setState(() {
                                filterStatus = value!;
                              });
                            },
                          ),
                        ),
                        
                        SizedBox(width: 4.w),
                        
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: sortBy,
                            decoration: InputDecoration(
                              labelText: 'ترتيب حسب',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'created', child: Text('الأحدث')),
                              DropdownMenuItem(value: 'name', child: Text('الاسم')),
                              DropdownMenuItem(value: 'views', child: Text('المشاهدات')),
                            ],
                            onChanged: (value) {
                              setState(() {
                                sortBy = value!;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 3.h),

              // Cards List
              Expanded(
                child: cards.isEmpty
                    ? _buildEmptyState(context)
                    : viewMode == 'grid'
                        ? _buildGridView(cards)
                        : _buildListView(cards),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/cards/create'),
        icon: const Icon(Icons.add),
        label: const Text('بطاقة جديدة'),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
          Icon(
            icon,
            color: color,
            size: 6.w,
          ),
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
            title,
            style: TextStyle(
              fontSize: 3.w,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.credit_card,
            size: 20.w,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
          ),
          SizedBox(height: 3.h),
          Text(
            'لا توجد بطاقات',
            style: TextStyle(
              fontSize: 5.w,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'ابدأ بإنشاء بطاقتك الأولى',
            style: TextStyle(
              fontSize: 3.5.w,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          SizedBox(height: 4.h),
          ElevatedButton.icon(
            onPressed: () => context.push('/cards/create'),
            icon: const Icon(Icons.add),
            label: const Text('إنشاء بطاقة جديدة'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridView(List cards) {
    return GridView.builder(
      padding: EdgeInsets.all(4.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 4.w,
        mainAxisSpacing: 4.w,
      ),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        final card = cards[index];
        return _buildCardItem(card);
      },
    );
  }

  Widget _buildListView(List cards) {
    return ListView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        final card = cards[index];
        return _buildCardListItem(card);
      },
    );
  }

  Widget _buildCardItem(dynamic card) {
    return GestureDetector(
      onTap: () => context.push('/cards/${card.id}'),
      child: Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with avatar and status
            Container(
              padding: EdgeInsets.all(4.w),
              child: Row(
                children: [
                  Container(
                    width: 12.w,
                    height: 12.w,
                    decoration: BoxDecoration(
                      color: hexToColor(card.colors.primary),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: card.avatar != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              card.avatar!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => _buildInitialAvatar(card),
                            ),
                          )
                        : _buildInitialAvatar(card),
                  ),
                  const Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.w),
                    decoration: BoxDecoration(
                      color: card.isActive ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      card.isActive ? 'نشطة' : 'غير نشطة',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 2.5.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Card info
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.name,
                    style: TextStyle(
                      fontSize: 4.w,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    card.title,
                    style: TextStyle(
                      fontSize: 3.w,
                      color: Colors.grey.shade600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (card.company != null) ...[
                    SizedBox(height: 0.5.h),
                    Text(
                      card.company!,
                      style: TextStyle(
                        fontSize: 2.5.w,
                        color: Colors.grey.shade500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),

            const Spacer(),

            // Stats
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem(
                    Icons.visibility,
                    formatNumber(card.views),
                    'مشاهدة',
                    Colors.blue,
                  ),
                  _buildStatItem(
                    Icons.share,
                    formatNumber(card.shares),
                    'مشاركة',
                    Colors.green,
                  ),
                  _buildStatItem(
                    Icons.touch_app,
                    formatNumber(card.clicks),
                    'نقرة',
                    Colors.orange,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardListItem(dynamic card) {
    return Container(
      margin: EdgeInsets.only(bottom: 4.w),
      padding: EdgeInsets.all(4.w),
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
      child: Row(
        children: [
          // Avatar
          Container(
            width: 15.w,
            height: 15.w,
            decoration: BoxDecoration(
              color: hexToColor(card.colors.primary),
              borderRadius: BorderRadius.circular(12),
            ),
            child: card.avatar != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      card.avatar!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _buildInitialAvatar(card),
                    ),
                  )
                : _buildInitialAvatar(card),
          ),

          SizedBox(width: 4.w),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.name,
                  style: TextStyle(
                    fontSize: 4.w,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  card.title,
                  style: TextStyle(
                    fontSize: 3.w,
                    color: Colors.grey.shade600,
                  ),
                ),
                if (card.company != null) ...[
                  SizedBox(height: 0.5.h),
                  Text(
                    card.company!,
                    style: TextStyle(
                      fontSize: 2.5.w,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
                SizedBox(height: 1.h),
                Row(
                  children: [
                    Text(
                      '${formatNumber(card.views)} مشاهدة',
                      style: TextStyle(
                        fontSize: 2.5.w,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Text(
                      '${formatNumber(card.shares)} مشاركة',
                      style: TextStyle(
                        fontSize: 2.5.w,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Status and actions
          Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.w),
                decoration: BoxDecoration(
                  color: card.isActive ? Colors.green : Colors.grey,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  card.isActive ? 'نشطة' : 'غير نشطة',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 2.5.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              GestureDetector(
                onTap: () => context.push('/cards/${card.id}'),
                child: Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: Theme.of(context).colorScheme.primary,
                    size: 4.w,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInitialAvatar(dynamic card) {
    return Center(
      child: Text(
        card.name.isNotEmpty ? card.name[0].toUpperCase() : 'M',
        style: TextStyle(
          color: Colors.white,
          fontSize: 6.w,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildStatItem(
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: 3.w,
            ),
            SizedBox(width: 1.w),
            Text(
              value,
              style: TextStyle(
                fontSize: 2.5.w,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 2.w,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
