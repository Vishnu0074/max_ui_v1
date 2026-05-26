import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:max_ui_v1/src/theme/max_ui_colors.dart';
import 'package:max_ui_v1/src/widgets/character_based_marquee.dart';

/// Describes one tab in [MaxUIBottomNavBar].
class MaxUIBottomNavDestination {
  final String iconPath;
  final String label;

  final IconData? icon;
  final Widget? iconWidget;
  final double? iconWidth;
  final double? iconHeight;
  final TextStyle? labelStyle;
  final TextStyle? selectedLabelStyle;
  final int? marqueeWidthInCharacters;

  const MaxUIBottomNavDestination({
    required this.label,
    this.iconPath = '',
    this.icon,
    this.iconWidget,
    this.iconWidth,
    this.iconHeight,
    this.labelStyle,
    this.selectedLabelStyle,
    this.marqueeWidthInCharacters,
  });
}

/// A custom bottom navigation bar with animated icons and extensive theming.
class MaxUIBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<MaxUIBottomNavDestination> destinations;

  final Color? selectedColor;
  final Color? unselectedColor;
  final Color? backgroundColor;
  final Gradient? backgroundGradient;
  final List<BoxShadow>? boxShadow;
  final BorderRadius? borderRadius;
  final Border? border;

  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry itemPadding;
  final MainAxisAlignment mainAxisAlignment;

  final double iconContainerSize;
  final double iconSize;
  final double selectedScale;
  final double unselectedScale;
  final Duration scaleDuration;
  final Curve scaleCurve;
  final Duration containerDuration;
  final Curve containerCurve;
  final double iconContainerBorderRadius;

  final TextStyle? labelStyle;
  final TextStyle? selectedLabelStyle;
  final double labelFontSize;
  final FontWeight selectedLabelWeight;
  final FontWeight unselectedLabelWeight;
  final int defaultMarqueeWidthInCharacters;
  final bool useMarquee;

  final bool showSafeAreaPadding;
  final double extraBottomPadding;

  final Widget Function(
    BuildContext context,
    int index,
    MaxUIBottomNavDestination destination,
    bool isSelected,
  )? itemBuilder;

  final Decoration? decoration;

  const MaxUIBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.destinations,
    this.selectedColor,
    this.unselectedColor,
    this.backgroundColor,
    this.backgroundGradient,
    this.boxShadow,
    this.borderRadius,
    this.border,
    this.padding = const EdgeInsets.only(left: 20, right: 20, top: 13, bottom: 10),
    this.itemPadding = const EdgeInsets.all(8),
    this.mainAxisAlignment = MainAxisAlignment.spaceAround,
    this.iconContainerSize = 35,
    this.iconSize = 24,
    this.selectedScale = 1.45,
    this.unselectedScale = 1.0,
    this.scaleDuration = const Duration(milliseconds: 700),
    this.scaleCurve = Curves.elasticOut,
    this.containerDuration = const Duration(milliseconds: 150),
    this.containerCurve = Curves.easeIn,
    this.iconContainerBorderRadius = 12,
    this.labelStyle,
    this.selectedLabelStyle,
    this.labelFontSize = 12,
    this.selectedLabelWeight = FontWeight.w600,
    this.unselectedLabelWeight = FontWeight.w400,
    this.defaultMarqueeWidthInCharacters = 10,
    this.useMarquee = true,
    this.showSafeAreaPadding = true,
    this.extraBottomPadding = 0,
    this.itemBuilder,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final bottomInset = showSafeAreaPadding
        ? (media.viewPadding.bottom > media.padding.bottom
            ? media.viewPadding.bottom
            : media.padding.bottom)
        : 0.0;

    final selected = selectedColor ?? MaxUIColors.primary;
    final unselected = unselectedColor ?? Colors.grey[600]!;
    final resolvedRadius = borderRadius ??
        const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        );

    final resolvedPadding = padding.add(
      EdgeInsets.only(bottom: bottomInset + extraBottomPadding),
    );

    return ClipRRect(
      borderRadius: resolvedRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: decoration ??
              BoxDecoration(
                color: backgroundGradient == null
                    ? (backgroundColor ?? Colors.white).withValues(alpha: 0.5)
                    : null,
                gradient: backgroundGradient,
                borderRadius: resolvedRadius,
                border: border,
                boxShadow: boxShadow ??
                    const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, -2),
                      ),
                    ],
              ),
          child: Padding(
            padding: resolvedPadding,
            child: Row(
              mainAxisAlignment: mainAxisAlignment,
              children: List.generate(destinations.length, (index) {
                final destination = destinations[index];
                final isSelected = currentIndex == index;

                if (itemBuilder != null) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => onTap(index),
                      child: itemBuilder!(
                        context,
                        index,
                        destination,
                        isSelected,
                      ),
                    ),
                  );
                }

                return _buildNavItem(
                  destination: destination,
                  isSelected: isSelected,
                  selectedColor: selected,
                  unselectedColor: unselected,
                  onTap: () => onTap(index),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required MaxUIBottomNavDestination destination,
    required bool isSelected,
    required Color selectedColor,
    required Color unselectedColor,
    required VoidCallback onTap,
  }) {
    final color = isSelected ? selectedColor : unselectedColor;
    final resolvedLabelStyle = isSelected
        ? (destination.selectedLabelStyle ??
            selectedLabelStyle ??
            labelStyle ??
            TextStyle(
              fontSize: labelFontSize,
              fontWeight: selectedLabelWeight,
              color: color,
            ))
        : (destination.labelStyle ??
            labelStyle ??
            TextStyle(
              fontSize: labelFontSize,
              fontWeight: unselectedLabelWeight,
              color: color,
            ));

    final labelChild = Text(destination.label, style: resolvedLabelStyle);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: containerDuration,
            curve: containerCurve,
            padding: itemPadding,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(iconContainerBorderRadius),
            ),
            child: SizedBox(
              width: iconContainerSize,
              height: iconContainerSize,
              child: Center(
                child: AnimatedScale(
                  duration: scaleDuration,
                  curve: scaleCurve,
                  scale: isSelected ? selectedScale : unselectedScale,
                  child: _buildIcon(
                    destination: destination,
                    isSelected: isSelected,
                    color: color,
                  ),
                ),
              ),
            ),
          ),
          if (useMarquee)
            CharacterBasedMarquee(
              widthInCharacters:
                  destination.marqueeWidthInCharacters ??
                  defaultMarqueeWidthInCharacters,
              child: labelChild,
            )
          else
            labelChild,
        ],
      ),
    );
  }

  Widget _buildIcon({
    required MaxUIBottomNavDestination destination,
    required bool isSelected,
    required Color color,
  }) {
    if (destination.iconWidget != null) {
      return destination.iconWidget!;
    }

    final w = destination.iconWidth ?? iconSize;
    final h = destination.iconHeight ?? iconSize;

    if (destination.iconPath.isNotEmpty) {
      return SvgPicture.asset(
        destination.iconPath,
        width: w,
        height: h,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    }

    return Icon(
      destination.icon ?? Icons.circle_outlined,
      size: w,
      color: color,
    );
  }
}
