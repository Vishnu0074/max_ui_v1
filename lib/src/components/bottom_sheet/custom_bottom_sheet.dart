import 'package:flutter/material.dart';

/// A reusable modal bottom sheet widget with animation and drag support.
///
/// This widget provides a clean, customizable bottom sheet implementation
/// with support for custom headers, drag indicators, and flexible content.
///
/// Example:
/// ```dart
/// MaxUIBottomSheet.show(
///   context: context,
///   title: 'Options',
///   child: Column(
///     children: [
///       ListTile(title: Text('Option 1')),
///       ListTile(title: Text('Option 2')),
///     ],
///   ),
/// )
/// ```
class MaxUIBottomSheet {
  /// Show a bottom sheet with the given configuration
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    String? title,
    bool showDragIndicator = true,
    double maxHeight = 0.9,
    Color? backgroundColor,
    double borderRadius = 20.0,
    VoidCallback? onClosed,
    bool enableDrag = true,
    bool isDismissible = true,
    Duration animationDuration = const Duration(milliseconds: 300),
  }) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.scaffoldBackgroundColor;

    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(borderRadius),
        ),
      ),
      builder: (BuildContext context) {
        return AnimatedPadding(
          duration: animationDuration,
          padding: MediaQuery.of(context).viewInsets,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * maxHeight,
            ),
            child: _MaxUIBottomSheetContent(
              title: title,
              child: child,
              backgroundColor: bgColor,
              showDragIndicator: showDragIndicator,
              borderRadius: borderRadius,
              onClosed: onClosed,
            ),
          ),
        );
      },
    ).then(
      (value) {
        onClosed?.call();
        return value;
      },
    );
  }
}

/// Internal content widget for bottom sheet
class _MaxUIBottomSheetContent extends StatelessWidget {
  final String? title;
  final Widget child;
  final Color backgroundColor;
  final bool showDragIndicator;
  final double borderRadius;
  final VoidCallback? onClosed;

  const _MaxUIBottomSheetContent({
    required this.title,
    required this.child,
    required this.backgroundColor,
    required this.showDragIndicator,
    required this.borderRadius,
    this.onClosed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(borderRadius),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag indicator
          if (showDragIndicator) ...[
            const SizedBox(height: 8),
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],

          // Title bar
          if (title != null) ...[
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title!,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.close,
                      color: theme.textTheme.bodyMedium?.color,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Divider(
              color: Colors.grey.shade200,
              height: 1,
            ),
          ],

          // Content
          Flexible(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bottom sheet builder for creating custom bottom sheets
class MaxUIBottomSheetBuilder {
  /// Create a custom bottom sheet configuration
  static Future<T?> showCustom<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    double maxHeight = 0.9,
    Color? backgroundColor,
    double borderRadius = 20.0,
    bool enableDrag = true,
    bool isDismissible = true,
    AnimationController? animationController,
  }) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.scaffoldBackgroundColor;

    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      transitionAnimationController: animationController,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(borderRadius),
        ),
      ),
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(borderRadius),
            ),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * maxHeight,
            ),
            child: builder(context),
          ),
        );
      },
    );
  }
}
