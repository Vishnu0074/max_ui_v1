import 'dart:ui';

import 'package:flutter/material.dart';

BoxDecoration maxUIGlassDecoration({
  Color? backgroundColor,
  Gradient? gradient,
  Border? border,
  double borderRadius = 18.0,
  double borderWidth = 1.0,
  List<BoxShadow>? boxShadow,
}) {
  return BoxDecoration(
    color: gradient == null
        ? (backgroundColor ?? Colors.white).withValues(alpha: 0.5)
        : null,
    gradient: gradient,
    borderRadius: BorderRadius.circular(borderRadius),
    border: border ??
        Border.all(
          color: Colors.white.withValues(alpha: 0.35),
          width: borderWidth,
        ),
    boxShadow: boxShadow ??
        [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
  );
}

/// A reusable container widget with support for glassmorphic styling,
/// shadows, gradients, borders, and other customization options.
///
/// This widget provides a flexible base for creating styled containers
/// with theme-aware defaults and consistent spacing.
///
/// Example:
/// ```dart
/// MaxUIContainer(
///   padding: EdgeInsets.all(16),
///   borderRadius: 12,
///   backgroundColor: Colors.white,
///   child: Text('Hello'),
/// )
/// ```
class MaxUIContainer extends StatelessWidget {
  /// The child widget to display inside the container
  final Widget child;

  /// Background color of the container
  final Color? backgroundColor;

  /// Gradient background (overrides backgroundColor if provided)
  final Gradient? backgroundGradient;

  /// Width of the container
  final double? width;

  /// Height of the container
  final double? height;

  /// Padding inside the container
  final EdgeInsets padding;

  /// Margin outside the container
  final EdgeInsets margin;

  /// Border radius of the container
  final double borderRadius;

  /// Show shadow below the container
  final bool showShadow;

  /// Shadow elevation/depth
  final double elevation;

  /// Shadow color
  final Color? shadowColor;

  /// Border configuration
  final Border? border;

  /// Border color (convenience for creating Border)
  final Color? borderColor;

  /// Border width (convenience for creating Border)
  final double borderWidth;

  /// Custom decoration (overrides other decoration properties if provided)
  final Decoration? decoration;

  /// Alignment of the child within the container
  final Alignment? alignment;

  /// Callback when containeris tapped
  final VoidCallback? onTap;

  /// Whether the container responds to taps
  final bool enableTap;

  /// How to clip children to the decoration shape
  final Clip clipBehavior;

  /// Optional size constraints
  final BoxConstraints? constraints;

  /// Offset for the shadow
  final Offset shadowOffset;

  const MaxUIContainer({
    super.key,
    required this.child,
    this.backgroundColor,
    this.backgroundGradient,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(16.0),
    this.margin = const EdgeInsets.all(0),
    this.borderRadius = 12.0,
    this.showShadow = false,
    this.elevation = 2.0,
    this.shadowColor,
    this.border,
    this.borderColor,
    this.borderWidth = 1.0,
    this.decoration,
    this.alignment,
    this.onTap,
    this.enableTap = false,
    this.clipBehavior = Clip.none,
    this.constraints,
    this.shadowOffset = Offset.zero,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final bgColor = backgroundColor ?? Colors.white;
    final shadowCol = shadowColor ?? Colors.black.withValues(alpha: 0.1);

    // Build the box decoration using shared glass styling.
    final boxDecoration = decoration ??
        maxUIGlassDecoration(
          backgroundColor: bgColor,
          gradient: backgroundGradient,
          borderRadius: borderRadius,
          border: border ??
              (borderColor != null
                  ? Border.all(
                      color: borderColor!,
                      width: borderWidth,
                    )
                  : null),
          borderWidth: borderWidth,
          boxShadow: showShadow
              ? [
                  BoxShadow(
                    color: shadowCol,
                    blurRadius: elevation,
                    offset: shadowOffset == Offset.zero
                        ? Offset(0, elevation / 2)
                        : shadowOffset,
                  ),
                ]
              : null,
        );

    final container = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: width,
          height: height,
          margin: margin,
          padding: padding,
          alignment: alignment,
          constraints: constraints,
          clipBehavior: clipBehavior,
          decoration: boxDecoration,
          child: child,
        ),
      ),
    );

    if (enableTap && onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: container,
      );
    }

    return container;
  }
}

/// A variant of MaxUIContainer with card-like styling (elevated with shadow)
class MaxUICard extends StatelessWidget {
  /// The child widget to display
  final Widget child;

  /// Card background color
  final Color? backgroundColor;

  /// Padding inside the card
  final EdgeInsets padding;

  /// Margin outside the card
  final EdgeInsets margin;

  /// Border radius of the card
  final double borderRadius;

  /// Card elevation/shadow
  final double elevation;

  /// Callback when card is tapped
  final VoidCallback? onTap;

  /// Whether to show a ripple effect on tap
  final bool showRipple;

  const MaxUICard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(16.0),
    this.margin = const EdgeInsets.all(8.0),
    this.borderRadius = 12.0,
    this.elevation = 2.0,
    this.onTap,
    this.showRipple = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? theme.scaffoldBackgroundColor;

    return MaxUIContainer(
      backgroundColor: bgColor,
      padding: padding,
      margin: margin,
      borderRadius: borderRadius,
      showShadow: true,
      elevation: elevation,
      child: onTap != null && showRipple
          ? Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(borderRadius),
                splashColor: theme.primaryColor.withValues(alpha: 0.1),
                child: child,
              ),
            )
          : GestureDetector(
              onTap: onTap,
              child: child,
            ),
    );
  }
}

/// A gradient container variant
class MaxUIGradientContainer extends StatelessWidget {
  /// The gradient to apply
  final Gradient gradient;

  /// Child widget to display
  final Widget child;

  /// Padding inside the container
  final EdgeInsets padding;

  /// Border radius
  final double borderRadius;

  /// Width of container
  final double? width;

  /// Height of container
  final double? height;

  const MaxUIGradientContainer({
    super.key,
    required this.gradient,
    required this.child,
    this.padding = const EdgeInsets.all(16.0),
    this.borderRadius = 12.0,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return MaxUIContainer(
      width: width,
      height: height,
      backgroundGradient: gradient,
      padding: padding,
      borderRadius: borderRadius,
      child: child,
    );
  }
}
