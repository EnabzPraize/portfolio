import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/seat_model.dart';

class BusSeatLayout extends StatelessWidget {
  final List<SeatModel> seats;
  final List<SeatModel> selectedSeats;
  final Function(SeatModel) onSeatTapped;

  const BusSeatLayout({
    super.key,
    required this.seats,
    required this.selectedSeats,
    required this.onSeatTapped,
  });

  Widget _buildSeatItem(SeatModel seat) {
    final isSelected = selectedSeats.any((s) => s.seatNumber == seat.seatNumber);
    final isOccupied = seat.isOccupied;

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
              const Icon(Icons.airline_seat_recline_normal_rounded, size: 16, color: AppColors.textSecondary),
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
    // Group seats by row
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
          // Bus Driver Cockpit Header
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
                    const Icon(Icons.drive_eta_rounded, size: 18, color: AppColors.textSecondary),
                    const SizedBox(width: 8),
                    Text(
                      'Driver Cabin',
                      style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.seatDriver,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.adjust_rounded, size: 18, color: AppColors.primary),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Seating Rows (2 Left - Aisle - 2 Right)
          ...sortedRowKeys.map((rowNum) {
            final rowSeats = rowsMap[rowNum]!..sort((a, b) => a.column.compareTo(b.column));
            final leftSeats = rowSeats.where((s) => s.column <= 2).toList();
            final rightSeats = rowSeats.where((s) => s.column > 2).toList();

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left 2 seats
                  Row(
                    children: [
                      for (final s in leftSeats) ...[
                        _buildSeatItem(s),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),

                  // Aisle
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

                  // Right 2 seats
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
