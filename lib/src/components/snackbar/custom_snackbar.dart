import 'dart:ui';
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

/// A custom styled snackbar widget with glass-morphism design
/// using backdrop blur and gradient effects.
///
/// This provides a modern, visually appealing snackbar with multiple
/// variant styles (success, error, warning, info) and responsive design.
///
/// Example:
/// ```dart
/// MaxUISnackbar.success(
///   context: context,
///   message: 'Operation successful!',
/// )
/// ```
class MaxUISnackbar {
  MaxUISnackbar._();

  /// Show a snackbar with the given configuration
  static void show({
    required BuildContext context,
    required String message,
    SnackbarType type = SnackbarType.info,
    Duration duration = const Duration(seconds: 4),
  }) {
    final (baseTint, icon) = _getStyleByType(type);

    final screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double maxWidth = isTablet ? 520 : screenWidth;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: duration,
        content: Align(
          alignment: Alignment.center,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        baseTint.withValues(alpha: 0.35),
                        baseTint.withValues(alpha: 0.18),
                      ],
                    ),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(icon, color: Colors.white, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          message,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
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

  /// Get style (tint color and icon) based on snackbar type
  static (Color, IconData) _getStyleByType(SnackbarType type) {
    return switch (type) {
      SnackbarType.success => (
        const Color(0xFF10B981), // Green
        Icons.check_circle_outline,
      ),
      SnackbarType.error => (
        const Color(0xFFEF4444), // Red
        Icons.error_outline,
      ),
      SnackbarType.warning => (
        const Color(0xFFF59E0B), // Amber/Orange
        Icons.warning_outlined,
      ),
      SnackbarType.info => (
        const Color(0xFF3B82F6), // Blue
        Icons.info_outlined,
      ),
    };
  }
}
