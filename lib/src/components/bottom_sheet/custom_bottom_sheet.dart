import 'dart:ui';

import 'package:flutter/material.dart';

/// Modal bottom sheet with drag support and extensive layout customization.
class MaxUIBottomSheet {
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    String? title,
    Widget? titleWidget,
    Widget? header,
    bool showDragIndicator = true,
    double dragIndicatorWidth = 40,
    double dragIndicatorHeight = 4,
    Color? dragIndicatorColor,
    double maxHeight = 0.9,
    Color? backgroundColor,
    double borderRadius = 20.0,
    VoidCallback? onClosed,
    bool enableDrag = true,
    bool isDismissible = true,
    bool useRootNavigator = true,
    bool isScrollControlled = true,
    Duration animationDuration = const Duration(milliseconds: 300),
    Curve animationCurve = Curves.easeOut,
    EdgeInsetsGeometry contentPadding = const EdgeInsets.all(16),
    EdgeInsetsGeometry? headerPadding,
    bool showCloseButton = true,
    IconData closeIcon = Icons.close,
    Color? closeIconColor,
    TextStyle? titleStyle,
    bool showDivider = true,
    Color? dividerColor,
    double dividerHeight = 1,
    BoxConstraints? constraints,
    ShapeBorder? shape,
    Widget Function(BuildContext context, Widget child)? wrapper,
  }) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.scaffoldBackgroundColor;

    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      useRootNavigator: useRootNavigator,
      shape: shape ??
          RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(borderRadius),
            ),
          ),
      builder: (BuildContext context) {
        Widget sheet = AnimatedPadding(
          duration: animationDuration,
          curve: animationCurve,
          padding: MediaQuery.of(context).viewInsets,
          child: ConstrainedBox(
            constraints: constraints ??
                BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * maxHeight,
                ),
            child: _MaxUIBottomSheetContent(
              title: title,
              titleWidget: titleWidget,
              header: header,
              backgroundColor: bgColor,
              showDragIndicator: showDragIndicator,
              dragIndicatorWidth: dragIndicatorWidth,
              dragIndicatorHeight: dragIndicatorHeight,
              dragIndicatorColor: dragIndicatorColor,
              borderRadius: borderRadius,
              contentPadding: contentPadding,
              headerPadding: headerPadding,
              showCloseButton: showCloseButton,
              closeIcon: closeIcon,
              closeIconColor: closeIconColor,
              titleStyle: titleStyle,
              showDivider: showDivider,
              dividerColor: dividerColor,
              dividerHeight: dividerHeight,
              child: child,
            ),
          ),
        );

        if (wrapper != null) {
          sheet = wrapper(context, sheet);
        }

        return sheet;
      },
    ).then((value) {
      onClosed?.call();
      return value;
    });
  }
}

class _MaxUIBottomSheetContent extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final Widget? header;
  final Widget child;
  final Color backgroundColor;
  final bool showDragIndicator;
  final double dragIndicatorWidth;
  final double dragIndicatorHeight;
  final Color? dragIndicatorColor;
  final double borderRadius;
  final EdgeInsetsGeometry contentPadding;
  final EdgeInsetsGeometry? headerPadding;
  final bool showCloseButton;
  final IconData closeIcon;
  final Color? closeIconColor;
  final TextStyle? titleStyle;
  final bool showDivider;
  final Color? dividerColor;
  final double dividerHeight;

  const _MaxUIBottomSheetContent({
    required this.title,
    required this.titleWidget,
    required this.header,
    required this.child,
    required this.backgroundColor,
    required this.showDragIndicator,
    required this.dragIndicatorWidth,
    required this.dragIndicatorHeight,
    this.dragIndicatorColor,
    required this.borderRadius,
    required this.contentPadding,
    this.headerPadding,
    required this.showCloseButton,
    required this.closeIcon,
    this.closeIconColor,
    this.titleStyle,
    required this.showDivider,
    this.dividerColor,
    required this.dividerHeight,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resolvedDragColor = dragIndicatorColor ?? Colors.grey.shade300;
    final resolvedHeaderPadding =
        headerPadding ?? const EdgeInsets.symmetric(horizontal: 16);

    return ClipRRect(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(borderRadius),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor.withValues(alpha: 0.5),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(borderRadius),
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.35),
              width: 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showDragIndicator) ...[
                const SizedBox(height: 8),
                Center(
                  child: Container(
                    width: dragIndicatorWidth,
                    height: dragIndicatorHeight,
                    decoration: BoxDecoration(
                      color: resolvedDragColor,
                      borderRadius: BorderRadius.circular(dragIndicatorHeight / 2),
                    ),
                  ),
                ),
              ],
              if (header != null)
                header!
              else if (title != null || titleWidget != null) ...[
                const SizedBox(height: 16),
                Padding(
                  padding: resolvedHeaderPadding,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: titleWidget ??
                            Text(
                              title!,
                              style: titleStyle ??
                                  theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                      ),
                      if (showCloseButton)
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            closeIcon,
                            color: closeIconColor ??
                                theme.textTheme.bodyMedium?.color,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                if (showDivider)
                  Divider(
                    color: dividerColor ?? Colors.grey.shade200,
                    height: dividerHeight,
                  ),
              ],
              Flexible(
                child: SingleChildScrollView(
                  child: Padding(padding: contentPadding, child: child),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MaxUIBottomSheetBuilder {
  static Future<T?> showCustom<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    double maxHeight = 0.9,
    Color? backgroundColor,
    double borderRadius = 20.0,
    bool enableDrag = true,
    bool isDismissible = true,
    bool useRootNavigator = true,
    AnimationController? transitionAnimationController,
    ShapeBorder? shape,
    BoxConstraints? constraints,
    EdgeInsetsGeometry? padding,
  }) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.scaffoldBackgroundColor;

    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      useRootNavigator: useRootNavigator,
      transitionAnimationController: transitionAnimationController,
      shape: shape ??
          RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(borderRadius),
            ),
          ),
      builder: (BuildContext context) {
        Widget content = ClipRRect(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(borderRadius),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                color: bgColor.withValues(alpha: 0.5),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(borderRadius),
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.35),
                  width: 1,
                ),
              ),
              child: ConstrainedBox(
                constraints: constraints ??
                    BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * maxHeight,
                    ),
                child: builder(context),
              ),
            ),
          ),
        );

        if (padding != null) {
          content = Padding(padding: padding, child: content);
        }

        return content;
      },
    );
  }
}
