import 'package:flutter/material.dart';

/// A customizable AppBar widget that follows Material Design principles
/// with Theme-aware styling and flexible layout options.
///
/// This widget provides a more flexible alternative to the standard AppBar
/// with support for custom heights, gradient backgrounds, and shadow effects.
///
/// Example:
/// ```dart
/// MaxUIAppBar(
///   title: 'My App',
///   onTitleTap: () => print('Title tapped'),
/// )
/// ```
class MaxUIAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// The title text displayed in the app bar
  final String title;

  /// Widget to display on the left side of the title
  final Widget? leading;

  /// List of widgets to display on the right side
  final List<Widget> actions;

  /// Custom height of the app bar (defaults to 56)
  final double height;

  /// Enable shadow below the app bar
  final bool showShadow;

  /// Custom background color (uses theme primary color if not provided)
  final Color? backgroundColor;

  /// Custom title text color (uses theme onPrimary if not provided)
  final Color? titleColor;

  /// Text style for the title
  final TextStyle? titleStyle;

  /// Whether to use a gradient background
  final Gradient? backgroundGradient;

  /// Callback when title is tapped
  final VoidCallback? onTitleTap;

  /// Whether to center the title
  final bool centerTitle;

  /// Elevation/shadow depth
  final double elevation;

  const MaxUIAppBar({
    super.key,
    required this.title,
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
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.primaryColor;
    final titleClr = titleColor ?? theme.colorScheme.onPrimary;

    return Container(
      decoration: BoxDecoration(
        gradient: backgroundGradient,
        color: backgroundGradient == null ? bgColor : null,
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: elevation,
                  offset: Offset(0, elevation / 2),
                )
              ]
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 8.0),
            ],
            Expanded(
              child: centerTitle
                  ? Center(
                      child: _buildTitleWidget(titleClr, titleStyle),
                    )
                  : _buildTitleWidget(titleClr, titleStyle),
            ),
            if (actions.isNotEmpty)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: actions.map((action) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: action,
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  /// Builds the title widget with optional tap handler
  Widget _buildTitleWidget(Color titleColor, TextStyle? customStyle) {
    final widget = Text(
      title,
      style: customStyle ??
          TextStyle(
            color: titleColor,
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
          ),
      overflow: TextOverflow.ellipsis,
    );

    if (onTitleTap != null) {
      return GestureDetector(
        onTap: onTitleTap,
        child: widget,
      );
    }

    return widget;
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
