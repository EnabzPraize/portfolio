import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

class SeatLegend extends StatelessWidget {
  const SeatLegend({super.key});

  Widget _buildLegendItem({
    required Color color,
    required Color borderColor,
    required String label,
    IconData? icon,
    Color? iconColor,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: borderColor, width: 1.2),
          ),
          child: icon != null
              ? Icon(icon, size: 12, color: iconColor ?? Colors.white)
              : null,
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildLegendItem(
            color: AppColors.seatAvailable,
            borderColor: AppColors.seatAvailableBorder,
            label: 'Available',
          ),
          _buildLegendItem(
            color: AppColors.seatSelected,
            borderColor: AppColors.seatSelected,
            label: 'Selected',
            icon: Icons.check,
            iconColor: Colors.white,
          ),
          _buildLegendItem(
            color: AppColors.seatOccupied,
            borderColor: AppColors.seatOccupied,
            label: 'Occupied',
            icon: Icons.close,
            iconColor: Colors.white70,
          ),
        ],
      ),
    );
  }
}
