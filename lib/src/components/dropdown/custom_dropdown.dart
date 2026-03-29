import 'package:flutter/material.dart';

/// A customizable dropdown widget with generic type support
/// and flexible item rendering.
///
/// This widget provides a more flexible alternative to DropdownButton
/// with support for custom item builders and consistent styling.
///
/// Example:
/// ```dart
/// MaxUIDropdown<String>(
///   items: ['Option 1', 'Option 2', 'Option 3'],
///   onChanged: (value) => print(value),
///   hint: 'Select an option',
/// )
/// ```
class MaxUIDropdown<T> extends StatefulWidget {
  /// List of items to display in dropdown
  final List<T> items;

  /// Callback when item is selected
  final ValueChanged<T> onChanged;

  /// Currently selected value
  final T? value;

  /// Hint text when no item is selected
  final String hint;

  /// Custom builder for dropdown items
  final Widget Function(BuildContext, T)? itemBuilder;

  /// Custom builder for selected item display
  final Widget Function(BuildContext, T)? selectedItemBuilder;

  /// Whether dropdown is enabled
  final bool enabled;

  /// Dropdown border radius
  final double borderRadius;

  /// Dropdown background color
  final Color? backgroundColor;

  /// Dropdown border color
  final Color? borderColor;

  /// Hint text style
  final TextStyle? hintStyle;

  /// Selected value text style
  final TextStyle? valueStyle;

  /// Dropdown elevation/shadow
  final double elevation;

  /// Icon color
  final Color? iconColor;

  /// Whether to show border
  final bool showBorder;

  /// Custom padding for dropdown content
  final EdgeInsets contentPadding;

  const MaxUIDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.hint = 'Select item',
    this.itemBuilder,
    this.selectedItemBuilder,
    this.enabled = true,
    this.borderRadius = 12.0,
    this.backgroundColor,
    this.borderColor,
    this.hintStyle,
    this.valueStyle,
    this.elevation = 2.0,
    this.iconColor,
    this.showBorder = true,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16.0,
      vertical: 12.0,
    ),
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
    final bgColor = widget.backgroundColor ?? theme.scaffoldBackgroundColor;
    final brdrColor = widget.borderColor ?? theme.dividerColor;
    final textColor = theme.textTheme.bodyMedium?.color ?? Colors.black;

    return Container(
      decoration: BoxDecoration(
        color: widget.enabled ? bgColor : Colors.grey.shade200,
        border: widget.showBorder
            ? Border.all(
                color: brdrColor,
                width: 1.0,
              )
            : null,
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: DropdownButton<T>(
        value: _selectedValue,
        onChanged: widget.enabled
            ? (T? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedValue = newValue;
                  });
                  widget.onChanged(newValue);
                }
              }
            : null,
        isExpanded: true,
        underline: const SizedBox.shrink(),
        hint: Padding(
          padding: widget.contentPadding,
          child: Text(
            widget.hint,
            style: widget.hintStyle ??
                TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 14,
                ),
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
                          TextStyle(
                            color: textColor,
                            fontSize: 14,
                          ),
                    ),
            ),
          );
        }).toList(),
        selectedItemBuilder: widget.selectedItemBuilder != null
            ? (BuildContext context) {
                return widget.items.map((T item) {
                  return widget.selectedItemBuilder!(context, item);
                }).toList();
              }
            : null,
        icon: Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Icon(
            Icons.expand_more,
            color: widget.iconColor ?? theme.primaryColor,
          ),
        ),
        elevation: widget.elevation.toInt(),
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
    );
  }
}

/// Dropdown menu item widget with custom styling
class MaxUIDropdownItem<T> extends StatelessWidget {
  /// The display label for the item
  final String label;

  /// Optional leading icon
  final IconData? leadingIcon;

  /// Optional trailing widget
  final Widget? trailing;

  /// Item text color
  final Color? textColor;

  /// Item background color
  final Color? backgroundColor;

  /// Whether item is enabled
  final bool enabled;

  const MaxUIDropdownItem({
    super.key,
    required this.label,
    this.leadingIcon,
    this.trailing,
    this.textColor,
    this.backgroundColor,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textCol = textColor ?? theme.textTheme.bodyMedium?.color;

    return Container(
      color: backgroundColor,
      child: Row(
        children: [
          if (leadingIcon != null) ...[
            Icon(
              leadingIcon,
              color: textCol,
              size: 18,
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: textCol,
                fontSize: 14,
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
