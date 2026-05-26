import 'dart:ui';

import 'package:flutter/material.dart';

/// A customizable AppBar with theme-aware defaults and full layout control.
///
/// Pass [titleWidget] to replace the default title [Text], or [decoration] to
/// override the entire bar background styling.
class MaxUIAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget> actions;

  final double height;
  final bool showShadow;
  final Color? backgroundColor;
  final Color? titleColor;
  final TextStyle? titleStyle;
  final Gradient? backgroundGradient;
  final VoidCallback? onTitleTap;
  final bool centerTitle;
  final double elevation;
  final Color? shadowColor;
  final Offset shadowOffset;
  final double shadowBlurRadius;

  final EdgeInsetsGeometry padding;
  final double leadingSpacing;
  final double actionSpacing;
  final MainAxisAlignment rowAlignment;
  final bool safeAreaTop;

  final Decoration? decoration;
  final Border? bottomBorder;
  final Widget? bottom;

  const MaxUIAppBar({
    super.key,
    required this.title,
    this.titleWidget,
    this.leading,
    this.actions = const [],
    this.height = 56.0,
    this.showShadow = true,
    this.backgroundColor,
    this.titleColor,
    this.titleStyle,
    this.backgroundGradient,
    this.onTitleTap,
    this.centerTitle = false,
    this.elevation = 2.0,
    this.shadowColor,
    this.shadowOffset = Offset.zero,
    this.shadowBlurRadius = 0,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.leadingSpacing = 8,
    this.actionSpacing = 8,
    this.rowAlignment = MainAxisAlignment.start,
    this.safeAreaTop = false,
    this.decoration,
    this.bottomBorder,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.primaryColor;
    final titleClr = titleColor ?? theme.colorScheme.onPrimary;
    final resolvedShadow = shadowColor ?? Colors.black.withValues(alpha: 0.1);
    final blur = shadowBlurRadius > 0 ? shadowBlurRadius : elevation;

    Widget bar = ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: decoration ??
              BoxDecoration(
                gradient: backgroundGradient,
                color: backgroundGradient == null
                    ? bgColor.withValues(alpha: 0.5)
                    : null,
                border: bottomBorder,
                boxShadow: showShadow
                    ? [
                        BoxShadow(
                          color: resolvedShadow,
                          blurRadius: blur,
                          offset: shadowOffset == Offset.zero
                              ? Offset(0, elevation / 2)
                              : shadowOffset,
                        ),
                      ]
                    : null,
              ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: padding,
                child: Row(
                  mainAxisAlignment: rowAlignment,
                  children: [
                    if (leading != null) ...[
                      leading!,
                      SizedBox(width: leadingSpacing),
                    ],
                    Expanded(
                      child: centerTitle
                          ? Center(child: _buildTitle(titleClr))
                          : _buildTitle(titleClr),
                    ),
                    if (actions.isNotEmpty)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: actions.map((action) {
                          return Padding(
                            padding: EdgeInsets.only(left: actionSpacing),
                            child: action,
                          );
                        }).toList(),
                      ),
                  ],
                ),
              ),
              if (bottom != null) bottom!,
            ],
          ),
        ),
      ),
    );

    if (safeAreaTop) {
      bar = SafeArea(bottom: false, child: bar);
    }

    return bar;
  }

  Widget _buildTitle(Color titleColor) {
    final widget = titleWidget ??
        Text(
          title,
          style: titleStyle ??
              TextStyle(
                color: titleColor,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
          overflow: TextOverflow.ellipsis,
        );

    if (onTitleTap != null) {
      return GestureDetector(onTap: onTitleTap, child: widget);
    }
    return widget;
  }

  @override
  Size get preferredSize {
    final bottomHeight = bottom != null ? 48.0 : 0.0;
    return Size.fromHeight(height + bottomHeight);
  }
}
