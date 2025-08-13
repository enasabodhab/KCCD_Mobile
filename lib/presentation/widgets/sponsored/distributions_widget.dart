import 'package:flutter/material.dart';
import 'package:kccd_user/core/constants/colors.dart';
import 'package:kccd_user/core/theme/style_manager.dart';
import 'package:kccd_user/data/models/distribution_model.dart';










import 'package:flutter_animate/flutter_animate.dart';

import '../../pages/sponsored/distrubuition_details.dart';
class DistributionCard extends StatelessWidget {
  final DistributionModel distribution;
  final VoidCallback? onTap;

  const DistributionCard({
    required this.distribution,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final (icon, primaryColor) = _getAidProperties(distribution.aidType);
    final statusColor = distribution.isDelivered ? Colors.green : Colors.orange;

    return _buildAnimatedCard(
      child: _buildCardContent(
        context: context,
        icon: icon,
        primaryColor: primaryColor,
        statusColor: statusColor,
      ),
    );
  }

  Widget _buildAnimatedCard({required Widget child}) {
    return child
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.1, end: 0, duration: 400.ms);
  }

  Widget _buildCardContent({
    required BuildContext context,
    required IconData icon,
    required Color primaryColor,
    required Color statusColor,
  }) {
    return GestureDetector(
      onTap: onTap ?? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DistributionDetailsScreen(
              distribution: distribution,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: _buildCardShadow(),
        child: Card(
          elevation: 0,
          shape: _buildCardShape(),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderSection(icon, primaryColor, statusColor),
                const SizedBox(height: 16),
                _buildFamilyNameSection(),
                const SizedBox(height: 12),
                _buildDistributionInfoSection(),
                const SizedBox(height: 12),
                _buildProgramDetailSection(),
                const SizedBox(height: 8),
                const Divider(height: 24, thickness: 1),
                _buildDeliveryStatusSection(primaryColor, statusColor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildCardShadow() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  ShapeBorder _buildCardShape() {
    return RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));
  }

  Widget _buildHeaderSection(
      IconData icon,
      Color primaryColor,
      Color statusColor,
      ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildAidTypeChip(icon, primaryColor),
        _buildIdChip('ID: ${distribution.id}'),
      ],
    );
  }

  Widget _buildAidTypeChip(IconData icon, Color color) {
    return Chip(

      visualDensity: VisualDensity.compact,
      backgroundColor: color.withValues(alpha: 0.1),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            distribution.aidType,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdChip(String text) {
    return Chip(
      visualDensity: VisualDensity.compact,
      backgroundColor: Colors.grey.withValues(alpha: 0.1),
      label: Text(
        text,
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildFamilyNameSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          distribution.familyName,
          style: getBoldStyle(color: AppColors.darkGrey, fontSize: 18),
        ),
        if (distribution.childId != null) ...[
          const SizedBox(height: 4),
          Text(
            'Child ID: ${distribution.childId}',
            style: getRegularStyle(color: Colors.grey.shade600),
          ),
        ],
      ],
    );
  }

  Widget _buildDistributionInfoSection() {
    return Column(
      children: [
        if (distribution.value != null)
          DetailItem(
            icon: Icons.attach_money,
            label: 'القيمة',
            value: '${distribution.value}',
          ),
        if (distribution.shopId != null)
          DetailItem(
            icon: Icons.store,
            label: 'المتجر',
            value: '${distribution.shopId}',
          ),
      ],
    );
  }

  Widget _buildProgramDetailSection() {
    return Column(
      children: [
        DetailItem(
          icon: Icons.assignment_outlined,
          label: 'البرنامج',
          value: distribution.programName,
        ),
        if (distribution.startDate != null && distribution.endDate != null)
          DetailItem(
            icon: Icons.calendar_today,
            label: 'الفترة',
            value: '${_formatDate(distribution.startDate!)} - ${_formatDate(distribution.endDate!)}',
          ),
      ],
    );
  }

  Widget _buildDeliveryStatusSection(Color primaryColor, Color statusColor) {
    return Row(
      children: [
        Icon(
          distribution.isDelivered ? Icons.check_circle : Icons.access_time,
          size: 18,
          color: statusColor,
        ),
        const SizedBox(width: 8),
        Text(
          distribution.isDelivered ? 'تم التسليم بنجاح' : 'في انتظار التوزيع',
          style: TextStyle(color: statusColor, fontWeight: FontWeight.w500),
        ),
        const Spacer(),
        Text(
          'عرض التفاصيل',
          style: TextStyle(color: primaryColor, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }

  (IconData, Color) _getAidProperties(String aidType) {
    return switch (aidType) {
      'لباس شتوي' => (Icons.person, Colors.blue.shade600),
      'لباس صيفي' => (Icons.wb_sunny_rounded, Colors.orange.shade600),
      'قرطاسية' => (Icons.menu_book_rounded, Colors.green.shade600),
      _ => (Icons.card_giftcard_rounded, Colors.purple.shade600),
    };
  }
}

//.........................................................











