import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/seat_model.dart';

class TrainSeatLayout extends StatelessWidget {
  final List<SeatModel> seats;
  final List<SeatModel> selectedSeats;
  final Function(SeatModel) onSeatTapped;
  final String coachName;

  const TrainSeatLayout({
    super.key,
    required this.seats,
    required this.selectedSeats,
    required this.onSeatTapped,
    this.coachName = 'Coach A (Standard Class)',
  });

  Widget _buildSeatItem(SeatModel seat) {
    final isSelected = selectedSeats.any((s) => s.seatNumber == seat.seatNumber);
    final isOccupied = seat.isOccupied;
    final isVip = seat.type == SeatType.vip;

    Color bgColor;
    Color borderColor;
    Color textColor;
    Widget? innerIcon;

    if (isSelected) {
      bgColor = AppColors.seatSelected;
      borderColor = AppColors.secondaryDark;
      textColor = Colors.white;
      innerIcon = const Icon(Icons.check_rounded, size: 14, color: Colors.white);
    } else if (isOccupied) {
      bgColor = AppColors.seatOccupied;
      borderColor = AppColors.darkSurfaceVariant;
      textColor = Colors.white54;
      innerIcon = const Icon(Icons.close_rounded, size: 12, color: Colors.white54);
    } else if (isVip) {
      bgColor = AppColors.accentLight.withValues(alpha: 0.5);
      borderColor = AppColors.accent;
      textColor = AppColors.textPrimary;
      innerIcon = null;
    } else {
      bgColor = AppColors.seatAvailable;
      borderColor = AppColors.seatAvailableBorder;
      textColor = AppColors.textPrimary;
      innerIcon = null;
    }

    return GestureDetector(
      onTap: isOccupied ? null : () => onSeatTapped(seat),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: 44,
        height: 48,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.secondary.withValues(alpha: 0.35),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (innerIcon != null)
              innerIcon
            else
              Icon(
                isVip ? Icons.stars_rounded : Icons.chair_rounded,
                size: 16,
                color: isVip ? AppColors.accent : AppColors.textSecondary,
              ),
            const SizedBox(height: 2),
            Text(
              seat.seatNumber,
              style: AppTextStyles.labelSmall.copyWith(
                fontSize: 10,
                color: textColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Map<int, List<SeatModel>> rowsMap = {};
    for (final seat in seats) {
      rowsMap.putIfAbsent(seat.row, () => []).add(seat);
    }

    final sortedRowKeys = rowsMap.keys.toList()..sort();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppDimensions.cardBorderRadius,
        border: Border.all(color: AppColors.border, width: 1.2),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        children: [
          // Train Coach Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.train_rounded, size: 18, color: AppColors.textSecondary),
                    const SizedBox(width: 8),
                    Text(
                      coachName,
                      style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'Direction of Travel ▲',
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Seating arrangement
          ...sortedRowKeys.map((rowNum) {
            final rowSeats = rowsMap[rowNum]!..sort((a, b) => a.column.compareTo(b.column));
            final leftSeats = rowSeats.where((s) => s.column <= 2).toList();
            final rightSeats = rowSeats.where((s) => s.column > 2).toList();

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left 2
                  Row(
                    children: [
                      for (final s in leftSeats) ...[
                        _buildSeatItem(s),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),

                  // Center aisle indicator
                  Container(
                    width: 28,
                    alignment: Alignment.center,
                    child: Text(
                      '$rowNum',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  // Right 2
                  Row(
                    children: [
                      for (final s in rightSeats) ...[
                        _buildSeatItem(s),
                        if (s != rightSeats.last) const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
