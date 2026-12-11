import 'package:material_ui/material_ui.dart';
import 'package:trackpense/core/extensions/color_extensions.dart';

/// Application color palette.
class AppColors {
  // Primary colors
  static const primary = Color(0xFF192F56);
  static final primaryLight = primary.lighten(0.8);
  static final primaryDark = primary.darken(0.5);

  // Transaction colors
  static const expense = Color(0xFFEC5542);
  static final expenseLight = expense.lighten(0.8);
  static final expenseDark = expense.darken(0.3);

  static const income = Color(0xFF47A275);
  static final incomeLight = income.lighten(0.8);
  static final incomeDark = income.darken(0.3);

  // Neutral colors
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const grey50 = Color(0xFFFAFAFA);
  static const grey100 = Color(0xFFF5F5F5);
  static const grey200 = Color(0xFFEEEEEE);
  static const grey300 = Color(0xFFE0E0E0);
  static const grey400 = Color(0xFFBDBDBD);
  static const grey500 = Color(0xFF9E9E9E);
  static const grey600 = Color(0xFF757575);
  static const grey700 = Color(0xFF616161);
  static const grey800 = Color(0xFF424242);
  static const grey900 = Color(0xFF212121);

  // Semantic colors
  static const success = Color(0xFF4CAF50);
  static const warning = Color(0xFFFF9800);
  static const error = Color(0xFFF44336);
  static const info = Color(0xFF2196F3);

  // Background colors
  static final background = primary.lighten(0.9);
  // static const surface = white;
  static const card = white;

  // Text colors
  static const textPrimary = grey900;
  static const textSecondary = grey600;
  static const textHint = grey400;
  static const textDisabled = grey300;

  // Border colors
  static const border = grey300;
  static const divider = grey200;
}
