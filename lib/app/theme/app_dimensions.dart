import 'package:flutter/material.dart';

class AppDimensions {
  // Screen padding
  static const double screenPadding = 20.0;
  static const double screenPaddingSmall = 16.0;
  static const double screenPaddingLarge = 24.0;

  // Spacing
  static const double spaceXS = 4.0;
  static const double spaceS = 8.0;
  static const double spaceM = 12.0;
  static const double spaceL = 16.0;
  static const double spaceXL = 20.0;
  static const double space2XL = 24.0;
  static const double space3XL = 32.0;
  static const double space4XL = 40.0;

  // Border Radius (14-18px specified in design system)
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 18.0;
  static const double radius2XL = 24.0;
  static const double radiusFull = 999.0;

  static final BorderRadius cardBorderRadius = BorderRadius.circular(radiusL);
  static final BorderRadius buttonBorderRadius = BorderRadius.circular(radiusM);
  static final BorderRadius inputBorderRadius = BorderRadius.circular(radiusM);
  static final BorderRadius sheetBorderRadius = const BorderRadius.vertical(top: Radius.circular(24.0));

  // Button Heights (48-52px specified in design system)
  static const double buttonHeight = 50.0;
  static const double buttonHeightSmall = 38.0;
  static const double buttonHeightLarge = 56.0;

  // Icon Sizes
  static const double iconXS = 14.0;
  static const double iconS = 18.0;
  static const double iconM = 22.0;
  static const double iconL = 28.0;
  static const double iconXL = 36.0;

  // Card Padding
  static const EdgeInsets cardPadding = EdgeInsets.all(16.0);
  static const EdgeInsets cardPaddingLarge = EdgeInsets.all(20.0);
}
