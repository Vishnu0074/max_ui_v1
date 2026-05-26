import 'package:flutter/material.dart';
import 'package:max_ui_v1/src/theme/max_ui_colors.dart';

/// A labeled dropdown field with loading state, pill styling, and full theming.
///
/// Use [itemBuilder] for custom menu rows, or [decoration] / [dropdownDecoration]
/// to override container styling entirely.
class MaxUIDropdownField extends StatelessWidget {
  final String label;
  final String? value;
  final String hint;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final bool isLoading;
  final bool readOnly;

  final bool showLabel;
  final Widget? labelWidget;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? valueStyle;
  final TextStyle? itemStyle;
  final TextStyle? loadingHintStyle;

  final Color? fillColor;
  final Color? borderColor;
  final Color? labelColor;
  final Color? hintColor;
  final Color? valueColor;
  final Color? dropdownColor;
  final Color? innerBorderColor;
  final Color? iconColor;

  final double borderRadius;
  final double dropdownMenuBorderRadius;
  final double borderWidth;
  final double loadingHeight;
  final double elevation;
  final double labelSpacing;
  final double bottomSpacing;
  final EdgeInsetsGeometry fieldPadding;
  final EdgeInsetsGeometry itemPadding;
  final EdgeInsetsGeometry loadingPadding;

  final IconData dropdownIcon;
  final double iconSize;
  final double? menuMaxHeight;
  final double? itemHeight;

  final List<BoxShadow>? boxShadow;
  final List<BoxShadow>? loadingBoxShadow;
  final CrossAxisAlignment crossAxisAlignment;

  final Widget? loadingWidget;
  final Widget Function(BuildContext context, String item)? itemBuilder;
  final Widget Function(BuildContext context, String? value)? selectedBuilder;

  /// Replaces the outer field [BoxDecoration].
  final BoxDecoration? decoration;

  /// Replaces the inner clip container decoration.
  final BoxDecoration? dropdownDecoration;

  final double loadingProgressSize;
  final double loadingProgressStrokeWidth;
  final Color? loadingProgressColor;

  const MaxUIDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
    this.isLoading = false,
    this.readOnly = false,
    this.showLabel = true,
    this.labelWidget,
    this.labelStyle,
    this.hintStyle,
    this.valueStyle,
    this.itemStyle,
    this.loadingHintStyle,
    this.fillColor,
    this.borderColor,
    this.labelColor,
    this.hintColor,
    this.valueColor,
    this.dropdownColor,
    this.innerBorderColor,
    this.iconColor,
    this.borderRadius = 45,
    this.dropdownMenuBorderRadius = 12,
    this.borderWidth = 1,
    this.loadingHeight = 60,
    this.elevation = 8,
    this.labelSpacing = 10,
    this.bottomSpacing = 10,
    this.fieldPadding = const EdgeInsets.symmetric(horizontal: 18),
    this.itemPadding = const EdgeInsets.symmetric(vertical: 12),
    this.loadingPadding = const EdgeInsets.symmetric(horizontal: 18),
    this.dropdownIcon = Icons.keyboard_arrow_down,
    this.iconSize = 24,
    this.menuMaxHeight,
    this.itemHeight,
    this.boxShadow,
    this.loadingBoxShadow,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.loadingWidget,
    this.itemBuilder,
    this.selectedBuilder,
    this.decoration,
    this.dropdownDecoration,
    this.loadingProgressSize = 20,
    this.loadingProgressStrokeWidth = 2,
    this.loadingProgressColor,
  });

  BoxDecoration _defaultFieldDecoration(Color resolvedBorder, Color resolvedFill) {
    return BoxDecoration(
      color: resolvedFill.withValues(alpha: 0.5),
      border: Border.all(color: resolvedBorder, width: borderWidth),
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: boxShadow ??
          [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
    );
  }

  BoxDecoration _defaultLoadingDecoration(Color resolvedBorder) {
    return BoxDecoration(
      color: Colors.white.withValues(alpha: 0.15),
      border: Border.all(color: resolvedBorder, width: borderWidth),
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: loadingBoxShadow ??
          [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
    );
  }

  TextStyle _resolvedLabelStyle() {
    return labelStyle ??
        TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: labelColor ?? MaxUIColors.textDark,
        );
  }

  TextStyle _resolvedHintStyle({double alpha = 0.5}) {
    return hintStyle ??
        TextStyle(
          color: (hintColor ?? MaxUIColors.textDark).withValues(alpha: alpha),
          fontSize: 16,
        );
  }

  TextStyle _resolvedValueStyle({required bool muted}) {
    final base = valueColor ?? MaxUIColors.textDark;
    return valueStyle ??
        TextStyle(
          color: muted ? base.withValues(alpha: 0.5) : base,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        );
  }

  @override
  Widget build(BuildContext context) {
    final resolvedBorder = borderColor ?? MaxUIColors.border;
    final resolvedFill = fillColor ?? MaxUIColors.fieldFill;
    final resolvedInnerBorder =
        innerBorderColor ?? Colors.white.withValues(alpha: 0.35);
    final resolvedIcon = iconColor ?? resolvedBorder;
    final resolvedDropdown =
        dropdownColor ?? Colors.white.withValues(alpha: 0.9);

    if (isLoading && items.isEmpty) {
      return Column(
        crossAxisAlignment: crossAxisAlignment,
        children: [
          if (showLabel) ...[
            labelWidget ?? Text(label, style: _resolvedLabelStyle()),
            SizedBox(height: labelSpacing),
          ],
          Container(
            height: loadingHeight,
            alignment: Alignment.center,
            padding: loadingPadding,
            decoration: decoration ?? _defaultLoadingDecoration(resolvedBorder),
            child: loadingWidget ??
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: loadingProgressSize,
                      height: loadingProgressSize,
                      child: CircularProgressIndicator(
                        strokeWidth: loadingProgressStrokeWidth,
                        color: loadingProgressColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      hint,
                      style: loadingHintStyle ?? _resolvedHintStyle(),
                    ),
                  ],
                ),
          ),
          SizedBox(height: bottomSpacing),
        ],
      );
    }

    final effectiveItems = items.isEmpty ? [''] : items;
    final muted = readOnly;

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        if (showLabel) ...[
          labelWidget ?? Text(label, style: _resolvedLabelStyle()),
          SizedBox(height: labelSpacing),
        ],
        Container(
          padding: fieldPadding,
          decoration:
              decoration ?? _defaultFieldDecoration(resolvedBorder, resolvedFill),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(borderRadius),
            child: Container(
              decoration: dropdownDecoration ??
                  BoxDecoration(
                    border: Border.all(color: resolvedInnerBorder),
                  ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: value,
                  hint: selectedBuilder != null
                      ? selectedBuilder!(context, null)
                      : Text(hint, style: _resolvedHintStyle()),
                  selectedItemBuilder: selectedBuilder != null
                      ? (context) => effectiveItems
                          .map((e) => selectedBuilder!(context, e))
                          .toList()
                      : null,
                  icon: Icon(dropdownIcon, color: resolvedIcon, size: iconSize),
                  isExpanded: true,
                  onChanged: readOnly ? null : onChanged,
                  dropdownColor: resolvedDropdown,
                  borderRadius: BorderRadius.circular(dropdownMenuBorderRadius),
                  elevation: elevation.toInt(),
                  menuMaxHeight: menuMaxHeight,
                  itemHeight: itemHeight,
                  style: _resolvedValueStyle(muted: muted),
                  items: effectiveItems.map((e) {
                    return DropdownMenuItem(
                      value: e,
                      child: itemBuilder != null
                          ? itemBuilder!(context, e)
                          : Container(
                              alignment: Alignment.centerLeft,
                              padding: itemPadding,
                              child: Text(
                                e,
                                style: itemStyle ??
                                    _resolvedValueStyle(muted: muted),
                              ),
                            ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: bottomSpacing),
      ],
    );
  }
}
