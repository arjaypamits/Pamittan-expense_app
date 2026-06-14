import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CategoryStyle {
  static Color color(String category) {
    switch (category) {
      case 'Food':
        return const Color(0xFFEA580C);
      case 'Transport':
        return const Color(0xFF0284C7);
      case 'Bills':
        return const Color(0xFF7C3AED);
      case 'Shopping':
        return const Color(0xFFDB2777);
      case 'Health':
        return const Color(0xFF059669);
      case 'Entertainment':
        return const Color(0xFFD97706);
      default:
        return AppColors.primary;
    }
  }

  static Color background(String category) {
    return color(category).withValues(alpha: 0.1);
  }
}
