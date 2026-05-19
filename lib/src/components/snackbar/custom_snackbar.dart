import 'package:flutter/material.dart';

enum SnackbarType { success, error, warning, info }

/// Custom snackbar with type presets and full [SnackBar] parameter control.
class MaxUISnackbar {
  static void show({
    required BuildContext context,
    required String message,
    SnackbarType type = SnackbarType.info,
    Duration duration = const Duration(seconds: 4),
    SnackBarAction? action,
    double borderRadius = 12,
    Color? backgroundColor,
    Color? iconColor,
    Color? textColor,
    IconData? icon,
    Widget? leading,
    Widget? content,
    TextStyle? messageStyle,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    double? width,
    double elevation = 2,
    SnackBarBehavior behavior = SnackBarBehavior.floating,
    DismissDirection dismissDirection = DismissDirection.down,
    ShapeBorder? shape,
    bool showCloseIcon = false,
    VoidCallback? onVisible,
    Animation<double>? animation,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final defaults = _getColorsByType(type, colorScheme);

    final bg = backgroundColor ?? defaults.$1;
    final icn = iconColor ?? defaults.$2;
    final txt = textColor ?? defaults.$3;
    final resolvedIcon = icon ?? _getIconByType(type);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: content ??
            Row(
              children: [
                leading ??
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Icon(resolvedIcon, color: icn, size: 20),
                    ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    message,
                    style: messageStyle ??
                        TextStyle(
                          color: txt,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ],
            ),
        backgroundColor: bg,
        duration: duration,
        behavior: behavior,
        margin: margin ?? const EdgeInsets.all(16),
        padding: padding,
        width: width,
        elevation: elevation,
        shape: shape ??
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
        action: action,
        dismissDirection: dismissDirection,
        showCloseIcon: showCloseIcon,
        onVisible: onVisible,
        animation: animation,
      ),
    );
  }

  static void success({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    Color? backgroundColor,
    Color? iconColor,
    Color? textColor,
    SnackBarAction? action,
    double borderRadius = 12,
  }) {
    show(
      context: context,
      message: message,
      type: SnackbarType.success,
      duration: duration,
      backgroundColor: backgroundColor,
      iconColor: iconColor,
      textColor: textColor,
      action: action,
      borderRadius: borderRadius,
    );
  }

  static void error({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 4),
    Color? backgroundColor,
    Color? iconColor,
    Color? textColor,
    SnackBarAction? action,
    double borderRadius = 12,
  }) {
    show(
      context: context,
      message: message,
      type: SnackbarType.error,
      duration: duration,
      backgroundColor: backgroundColor,
      iconColor: iconColor,
      textColor: textColor,
      action: action,
      borderRadius: borderRadius,
    );
  }

  static void warning({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    Color? backgroundColor,
    Color? iconColor,
    Color? textColor,
    SnackBarAction? action,
    double borderRadius = 12,
  }) {
    show(
      context: context,
      message: message,
      type: SnackbarType.warning,
      duration: duration,
      backgroundColor: backgroundColor,
      iconColor: iconColor,
      textColor: textColor,
      action: action,
      borderRadius: borderRadius,
    );
  }

  static void info({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    Color? backgroundColor,
    Color? iconColor,
    Color? textColor,
    SnackBarAction? action,
    double borderRadius = 12,
  }) {
    show(
      context: context,
      message: message,
      type: SnackbarType.info,
      duration: duration,
      backgroundColor: backgroundColor,
      iconColor: iconColor,
      textColor: textColor,
      action: action,
      borderRadius: borderRadius,
    );
  }

  static IconData _getIconByType(SnackbarType type) {
    return switch (type) {
      SnackbarType.success => Icons.check_circle,
      SnackbarType.error => Icons.error,
      SnackbarType.warning => Icons.warning,
      SnackbarType.info => Icons.info,
    };
  }

  static (Color, Color, Color) _getColorsByType(
    SnackbarType type,
    ColorScheme colorScheme,
  ) {
    return switch (type) {
      SnackbarType.success => (
          const Color(0xFFF0F9FF).withValues(alpha: 0.95),
          const Color(0xFF10B981),
          const Color(0xFF047857),
        ),
      SnackbarType.error => (
          const Color(0xFFFEF2F2).withValues(alpha: 0.95),
          const Color(0xFFEF4444),
          const Color(0xFFDC2626),
        ),
      SnackbarType.warning => (
          const Color(0xFFFEF3C7).withValues(alpha: 0.95),
          const Color(0xFFF59E0B),
          const Color(0xFFD97706),
        ),
      SnackbarType.info => (
          const Color(0xFFF0F9FF).withValues(alpha: 0.95),
          const Color(0xFF3B82F6),
          const Color(0xFF1D4ED8),
        ),
    };
  }
}
