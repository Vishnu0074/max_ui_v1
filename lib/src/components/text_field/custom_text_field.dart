import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:max_ui_v1/src/theme/max_ui_colors.dart';

/// A labeled text field with pill-shaped borders and extensive styling options.
///
/// Pass [decoration] to fully override the built-in [InputDecoration], or use
/// the individual style parameters for common tweaks.
class MaxUITextField extends StatelessWidget {
  final String label;
  final String hint;

  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final int maxLines;
  final int? minLines;
  final bool readOnly;
  final bool enabled;
  final bool autofocus;
  final List<TextInputFormatter> inputFormatters;

  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? prefix;
  final Widget? suffix;

  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final VoidCallback? onTap;
  final void Function(PointerDownEvent)? onTapOutside;

  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final int? maxLength;
  final MaxLengthEnforcement? maxLengthEnforcement;
  final bool autocorrect;
  final bool enableSuggestions;
  final String? initialValue;
  final TextAlign textAlign;
  final TextAlignVertical? textAlignVertical;

  final bool showLabel;
  final Widget? labelWidget;
  final TextStyle? labelStyle;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;

  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final Color? disabledBorderColor;
  final Color? cursorColor;
  final Color? labelColor;
  final Color? hintColor;

  final double borderRadius;
  final double borderWidth;
  final double focusedBorderWidth;
  final double errorBorderWidth;
  final EdgeInsetsGeometry contentPadding;
  final double labelSpacing;
  final double bottomSpacing;
  final CrossAxisAlignment crossAxisAlignment;
  final bool filled;

  /// When set, replaces the auto-built [InputDecoration] entirely.
  final InputDecoration? decoration;

  const MaxUITextField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.focusNode,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.maxLines = 1,
    this.minLines,
    this.readOnly = false,
    this.enabled = true,
    this.autofocus = false,
    this.inputFormatters = const [],
    this.prefixIcon,
    this.suffixIcon,
    this.prefix,
    this.suffix,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.onTapOutside,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.maxLength,
    this.maxLengthEnforcement,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.initialValue,
    this.textAlign = TextAlign.start,
    this.textAlignVertical,
    this.showLabel = true,
    this.labelWidget,
    this.labelStyle,
    this.textStyle,
    this.hintStyle,
    this.errorStyle,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.disabledBorderColor,
    this.cursorColor,
    this.labelColor,
    this.hintColor,
    this.borderRadius = 45,
    this.borderWidth = 1.2,
    this.focusedBorderWidth = 1.5,
    this.errorBorderWidth = 1.2,
    this.contentPadding = const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
    this.labelSpacing = 10,
    this.bottomSpacing = 10,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.filled = true,
    this.decoration,
  });

  InputDecoration _buildDecoration() {
    final resolvedBorder = borderColor ?? MaxUIColors.border;
    final resolvedFocus = focusedBorderColor ?? MaxUIColors.primary;
    final resolvedError = errorBorderColor ?? Colors.red;
    final resolvedDisabled = disabledBorderColor ?? MaxUIColors.border;
    final radius = BorderRadius.circular(borderRadius);
    final hintCol = hintColor ?? MaxUIColors.textDark.withValues(alpha: 0.45);

    return InputDecoration(
      hintText: hint,
      filled: filled,
      fillColor: fillColor ?? MaxUIColors.fieldFill,
      hintStyle: hintStyle ?? TextStyle(color: hintCol, fontSize: 15),
      errorStyle: errorStyle,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      prefix: prefix,
      suffix: suffix,
      contentPadding: contentPadding,
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: resolvedBorder, width: borderWidth),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: resolvedFocus, width: focusedBorderWidth),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: resolvedDisabled, width: borderWidth),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: resolvedError, width: errorBorderWidth),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(
          color: resolvedError,
          width: focusedBorderWidth,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resolvedLabelColor = labelColor ?? MaxUIColors.textDark;

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        if (showLabel) ...[
          labelWidget ??
              Text(
                label,
                style: labelStyle ??
                    theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: resolvedLabelColor,
                    ),
              ),
          SizedBox(height: labelSpacing),
        ],
        TextFormField(
          controller: controller,
          initialValue: initialValue,
          focusNode: focusNode,
          keyboardType: keyboardType,
          obscureText: obscureText,
          maxLines: maxLines,
          minLines: minLines,
          readOnly: readOnly,
          enabled: enabled,
          autofocus: autofocus,
          inputFormatters: inputFormatters,
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          onTap: onTap,
          onTapOutside: onTapOutside ??
              (_) => FocusManager.instance.primaryFocus?.unfocus(),
          textCapitalization: textCapitalization,
          textInputAction: textInputAction,
          maxLength: maxLength,
          maxLengthEnforcement: maxLengthEnforcement,
          autocorrect: autocorrect,
          enableSuggestions: enableSuggestions,
          textAlign: textAlign,
          textAlignVertical: textAlignVertical,
          style: textStyle ??
              theme.textTheme.bodyMedium?.copyWith(color: resolvedLabelColor),
          cursorColor: cursorColor ?? MaxUIColors.primary,
          decoration: decoration ?? _buildDecoration(),
        ),
        SizedBox(height: bottomSpacing),
      ],
    );
  }
}
