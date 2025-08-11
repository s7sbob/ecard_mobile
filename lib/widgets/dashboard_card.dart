import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import '../core/models/card_model.dart';
import '../utils/helpers.dart';

class DashboardCard extends StatelessWidget {
  final CardModel card;

  const DashboardCard({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/cards/${card.id}'),
      child: Container(
        margin: EdgeInsets.only(bottom: 4.w),
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header
            Row(
              children: [
                // Avatar
                Container(
                  width: 14.w,
                  height: 14.w,
                  decoration: BoxDecoration(
                    color: hexToColor(card.colors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: card.avatar != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          card.avatar!,
                          width: 14.w,
                          height: 14.w,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _buildInitialAvatar(),
                        ),
                      )
                    : _buildInitialAvatar(),
                ),
                
                SizedBox(width: 3.w),
                
                // Card Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        card.name,
                        style: TextStyle(
                          fontSize: 4.w,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      
                      SizedBox(height: 0.5.h),
                      
                      Text(
                        card.title,
                        style: TextStyle(
                          fontSize: 3.w,
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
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
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                
                // Status Badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.w),
                  decoration: BoxDecoration(
                    color: card.isActive 
                      ? Colors.green.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    card.isActive ? 'نشطة' : 'غير نشطة',
                    style: TextStyle(
                      fontSize: 2.5.w,
                      color: card.isActive ? Colors.green.shade700 : Colors.grey.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 3.h),
            
            // Stats Row
            Row(
              children: [
                _buildStatItem(
                  context,
                  Icons.visibility,
                  formatNumber(card.views),
                  'مشاهدة',
                  const Color(0xFF006BE3),
                ),
                
                SizedBox(width: 6.w),
                
                _buildStatItem(
                  context,
                  Icons.share,
                  formatNumber(card.shares),
                  'مشاركة',
                  const Color(0xFF7EDDB9),
                ),
                
                SizedBox(width: 6.w),
                
                _buildStatItem(
                  context,
                  Icons.touch_app,
                  formatNumber(card.clicks),
                  'نقرة',
                  const Color(0xFFFACC15),
                ),
                
                const Spacer(),
                
                // Action Button
                GestureDetector(
                  onTap: () => context.push('/cards/${card.id}'),
                  child: Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: hexToColor(card.colors.primary).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: hexToColor(card.colors.primary),
                      size: 4.w,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInitialAvatar() {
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
    BuildContext context,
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
              size: 4.w,
            ),
            SizedBox(width: 1.w),
            Text(
              value,
              style: TextStyle(
                fontSize: 3.5.w,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
        SizedBox(height: 0.5.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 2.5.w,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }
}
