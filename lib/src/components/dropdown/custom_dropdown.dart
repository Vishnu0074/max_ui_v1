import 'dart:ui';

import 'package:flutter/material.dart';

/// Generic dropdown with custom builders and full styling control.
///
/// Pass [decoration] to override the outer container [BoxDecoration].
class MaxUIDropdown<T> extends StatefulWidget {
  final List<T> items;
  final ValueChanged<T> onChanged;
  final T? value;
  final String hint;

  final Widget Function(BuildContext, T)? itemBuilder;
  final Widget Function(BuildContext, T)? selectedItemBuilder;
  final Widget Function(BuildContext, T?)? hintBuilder;

  final bool enabled;
  final double borderRadius;
  final double borderWidth;
  final Color? backgroundColor;
  final Color? disabledBackgroundColor;
  final Color? borderColor;
  final Color? dropdownColor;
  final TextStyle? hintStyle;
  final TextStyle? valueStyle;
  final double elevation;
  final IconData dropdownIcon;
  final Color? iconColor;
  final double iconSize;
  final EdgeInsetsGeometry iconPadding;
  final bool showBorder;
  final EdgeInsetsGeometry contentPadding;
  final double? menuMaxHeight;
  final double? itemHeight;
  final bool isExpanded;
  final bool isDense;
  final AlignmentGeometry alignment;

  final BoxDecoration? decoration;
  final Widget? underline;
  final Widget? icon;

  const MaxUIDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.hint = 'Select item',
    this.itemBuilder,
    this.selectedItemBuilder,
    this.hintBuilder,
    this.enabled = true,
    this.borderRadius = 12.0,
    this.borderWidth = 1.0,
    this.backgroundColor,
    this.disabledBackgroundColor,
    this.borderColor,
    this.dropdownColor,
    this.hintStyle,
    this.valueStyle,
    this.elevation = 2.0,
    this.dropdownIcon = Icons.expand_more,
    this.iconColor,
    this.iconSize = 24,
    this.iconPadding = const EdgeInsets.only(right: 8),
    this.showBorder = true,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 12,
    ),
    this.menuMaxHeight,
    this.itemHeight,
    this.isExpanded = true,
    this.isDense = false,
    this.alignment = AlignmentDirectional.centerStart,
    this.decoration,
    this.underline,
    this.icon,
  });

  @override
  State<MaxUIDropdown<T>> createState() => _MaxUIDropdownState<T>();
}

class _MaxUIDropdownState<T> extends State<MaxUIDropdown<T>> {
  late T? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.value;
  }

  @override
  void didUpdateWidget(MaxUIDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _selectedValue = widget.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = widget.enabled
        ? (widget.backgroundColor ?? theme.scaffoldBackgroundColor).withValues(alpha: 0.5)
        : (widget.disabledBackgroundColor ?? Colors.grey.shade200).withValues(alpha: 0.5);
    final brdrColor = widget.borderColor ?? theme.dividerColor;
    final textColor = theme.textTheme.bodyMedium?.color ?? Colors.black;

    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: widget.decoration ??
              BoxDecoration(
                color: bgColor,
                border: widget.showBorder
                    ? Border.all(color: brdrColor, width: widget.borderWidth)
                    : null,
                borderRadius: BorderRadius.circular(widget.borderRadius),
              ),
          child: DropdownButton<T>(
        value: _selectedValue,
        onChanged: widget.enabled
            ? (T? newValue) {
                if (newValue != null) {
                  setState(() => _selectedValue = newValue);
                  widget.onChanged(newValue);
                }
              }
            : null,
        isExpanded: widget.isExpanded,
        isDense: widget.isDense,
        alignment: widget.alignment,
        underline: widget.underline ?? const SizedBox.shrink(),
        dropdownColor: widget.dropdownColor,
        menuMaxHeight: widget.menuMaxHeight,
        itemHeight: widget.itemHeight,
        hint: Padding(
          padding: widget.contentPadding,
          child: widget.hintBuilder != null
              ? widget.hintBuilder!(context, null)
              : Text(
                  widget.hint,
                  style: widget.hintStyle ??
                      TextStyle(color: Colors.grey.shade500, fontSize: 14),
                ),
        ),
        items: widget.items.map((T item) {
          return DropdownMenuItem<T>(
            value: item,
            child: Padding(
              padding: widget.contentPadding,
              child: widget.itemBuilder != null
                  ? widget.itemBuilder!(context, item)
                  : Text(
                      item.toString(),
                      style: widget.valueStyle ??
                          TextStyle(color: textColor, fontSize: 14),
                    ),
            ),
          );
        }).toList(),
        selectedItemBuilder: widget.selectedItemBuilder != null
            ? (context) => widget.items
                .map((item) => widget.selectedItemBuilder!(context, item))
                .toList()
            : null,
        icon: widget.icon ??
            Padding(
              padding: widget.iconPadding,
              child: Icon(
                widget.dropdownIcon,
                color: widget.iconColor ?? theme.primaryColor,
                size: widget.iconSize,
              ),
            ),
        elevation: widget.elevation.toInt(),
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
          ),
        ),
      );
  }
}

/// Styled row for use inside [MaxUIDropdown] [itemBuilder].
class MaxUIDropdownItem extends StatelessWidget {
  final String label;
  final IconData? leadingIcon;
  final Widget? trailing;
  final Color? textColor;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final double iconSize;
  final double spacing;
  final bool enabled;
  final EdgeInsetsGeometry padding;

  const MaxUIDropdownItem({
    super.key,
    required this.label,
    this.leadingIcon,
    this.trailing,
    this.textColor,
    this.backgroundColor,
    this.textStyle,
    this.iconSize = 18,
    this.spacing = 8,
    this.enabled = true,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textCol = textColor ?? theme.textTheme.bodyMedium?.color;

    return Container(
      color: backgroundColor,
      padding: padding,
      child: Row(
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon, color: textCol, size: iconSize),
            SizedBox(width: spacing),
          ],
          Expanded(
            child: Text(
              label,
              style: textStyle ?? TextStyle(color: textCol, fontSize: 14),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
