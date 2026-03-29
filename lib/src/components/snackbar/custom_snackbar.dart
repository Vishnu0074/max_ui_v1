import 'package:flutter/material.dart';

/// Enum defining snackbar types with different visual styles
enum SnackbarType {
  /// Success message with green accent
  success,

  /// Error message with red accent
  error,

  /// Warning message with orange/yellow accent
  warning,

  /// Information message with blue accent
  info,
}

/// A custom styled snackbar widget with animation support
/// and multiple variant styles.
///
/// This provides a more customizable alternative to the standard SnackBar
/// with predefined types (success, error, warning, info) and smooth animations.
///
/// Example:
/// ```dart
/// MaxUISnackbar.show(
///   context: context,
///   message: 'Operation successful!',
///   type: SnackbarType.success,
/// )
/// ```
class MaxUISnackbar {
  /// Show a snackbar with the given configuration
  static void show({
    required BuildContext context,
    required String message,
    SnackbarType type = SnackbarType.info,
    Duration duration = const Duration(seconds: 4),
    SnackBarAction? action,
    double borderRadius = 12.0,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Determine colors based on type
    final (backgroundColor, iconColor, textColor) =
        _getColorsByType(type, colorScheme);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Icon(
                _getIconByType(type),
                color: iconColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        action: action,
      ),
    );
  }

  /// Show a success snackbar
  static void success({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context: context,
      message: message,
      type: SnackbarType.success,
      duration: duration,
    );
  }

  /// Show an error snackbar
  static void error({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 4),
  }) {
    show(
      context: context,
      message: message,
      type: SnackbarType.error,
      duration: duration,
    );
  }

  /// Show a warning snackbar
  static void warning({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context: context,
      message: message,
      type: SnackbarType.warning,
      duration: duration,
    );
  }

  /// Show an info snackbar
  static void info({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context: context,
      message: message,
      type: SnackbarType.info,
      duration: duration,
    );
  }

  /// Get icon based on snackbar type
  static IconData _getIconByType(SnackbarType type) {
    return switch (type) {
      SnackbarType.success => Icons.check_circle,
      SnackbarType.error => Icons.error,
      SnackbarType.warning => Icons.warning,
      SnackbarType.info => Icons.info,
    };
  }

  /// Get colors based on snackbar type
  /// Returns (backgroundColor, iconColor, textColor)
  static (Color, Color, Color) _getColorsByType(
    SnackbarType type,
    ColorScheme colorScheme,
  ) {
    return switch (type) {
      SnackbarType.success => (
          const Color(0xFFF0F9FF).withOpacity(0.95),
          const Color(0xFF10B981),
          const Color(0xFF047857),
        ),
      SnackbarType.error => (
          const Color(0xFFFEF2F2).withOpacity(0.95),
          const Color(0xFFEF4444),
          const Color(0xFFDC2626),
        ),
      SnackbarType.warning => (
          const Color(0xFFFEF3C7).withOpacity(0.95),
          const Color(0xFFF59E0B),
          const Color(0xFFD97706),
        ),
      SnackbarType.info => (
          const Color(0xFFF0F9FF).withOpacity(0.95),
          const Color(0xFF3B82F6),
          const Color(0xFF1D4ED8),
        ),
    };
  }
}
