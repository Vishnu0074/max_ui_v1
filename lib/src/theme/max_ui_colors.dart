import 'package:flutter/material.dart';

/// Default color palette used by Max UI form and navigation components.
///
/// Override at runtime via [MaxUIColors.configure] or pass explicit colors on
/// individual widgets when needed.
class MaxUIColors {
  MaxUIColors._();

  static Color primary = const Color(0xFF009688);
  static Color border = const Color(0xFFE0E0E0);
  static Color textDark = const Color(0xFF212121);
  static Color fieldFill = const Color(0xFFF8F8F8);

  /// Applies a custom palette for the whole package.
  static void configure({
    Color? primary,
    Color? border,
    Color? textDark,
    Color? fieldFill,
  }) {
    if (primary != null) MaxUIColors.primary = primary;
    if (border != null) MaxUIColors.border = border;
    if (textDark != null) MaxUIColors.textDark = textDark;
    if (fieldFill != null) MaxUIColors.fieldFill = fieldFill;
  }

  /// Resets to the built-in defaults.
  static void reset() {
    primary = const Color(0xFF009688);
    border = const Color(0xFFE0E0E0);
    textDark = const Color(0xFF212121);
    fieldFill = const Color(0xFFF8F8F8);
  }
}
