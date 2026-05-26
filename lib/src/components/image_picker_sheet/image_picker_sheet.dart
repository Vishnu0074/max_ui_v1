import 'dart:ui';

import 'package:flutter/material.dart';
import '../bottom_sheet/custom_bottom_sheet.dart';

enum ImagePickerSource { camera, gallery }

/// Styling for each option row in the image picker sheet.
class MaxUIImagePickerOptionStyle {
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color? borderColor;
  final double borderWidth;
  final double iconContainerSize;
  final double iconSize;
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final TextStyle? labelStyle;
  final TextStyle? descriptionStyle;
  final IconData trailingIcon;
  final Color? trailingIconColor;
  final double trailingIconSize;
  final Color? splashColor;
  final double spacing;

  const MaxUIImagePickerOptionStyle({
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 12,
    this.borderColor,
    this.borderWidth = 1,
    this.iconContainerSize = 56,
    this.iconSize = 28,
    this.iconBackgroundColor,
    this.iconColor,
    this.labelStyle,
    this.descriptionStyle,
    this.trailingIcon = Icons.arrow_forward_ios,
    this.trailingIconColor,
    this.trailingIconSize = 16,
    this.splashColor,
    this.spacing = 16,
  });
}

/// UI-only image picker bottom sheet with full customization.
class MaxUIImagePickerSheet {
  static Future<ImagePickerSource?> show({
    required BuildContext context,
    required Function(ImagePickerSource) onSourceSelected,
    String title = 'Pick Image',
    String cameraLabel = 'Take Photo',
    String cameraDescription = 'Use your camera',
    String galleryLabel = 'Choose from Gallery',
    String galleryDescription = 'Select from your photos',
    VoidCallback? onClosed,
    double maxHeight = 0.5,
    MaxUIImagePickerOptionStyle optionStyle = const MaxUIImagePickerOptionStyle(),
    double optionSpacing = 8,
    EdgeInsetsGeometry? contentPadding,
    Color? backgroundColor,
    double borderRadius = 20,
    Widget? titleWidget,
    bool showCloseButton = true,
  }) {
    return MaxUIBottomSheet.show<ImagePickerSource?>(
      context: context,
      title: title,
      titleWidget: titleWidget,
      maxHeight: maxHeight,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      contentPadding: contentPadding ?? const EdgeInsets.all(16),
      showCloseButton: showCloseButton,
      onClosed: onClosed,
      child: _ImagePickerSheetContent(
        onSourceSelected: onSourceSelected,
        cameraLabel: cameraLabel,
        cameraDescription: cameraDescription,
        galleryLabel: galleryLabel,
        galleryDescription: galleryDescription,
        optionStyle: optionStyle,
        optionSpacing: optionSpacing,
      ),
    );
  }

  static Future<ImagePickerSource?> showAdvanced({
    required BuildContext context,
    required Function(ImagePickerSource) onSourceSelected,
    String title = 'Select Source',
    bool showCamera = true,
    bool showGallery = true,
    String cameraLabel = 'Take Photo',
    String cameraDescription = 'Capture a new photo',
    String galleryLabel = 'Choose from Gallery',
    String galleryDescription = 'Select existing photo',
    VoidCallback? onClosed,
    double maxHeight = 0.5,
    IconData? cameraIcon,
    IconData? galleryIcon,
    Widget? cameraLeading,
    Widget? galleryLeading,
    MaxUIImagePickerOptionStyle optionStyle = const MaxUIImagePickerOptionStyle(),
    double optionSpacing = 8,
    EdgeInsetsGeometry? contentPadding,
    Color? backgroundColor,
    double borderRadius = 20,
    Widget? titleWidget,
    bool showCloseButton = true,
    Widget Function(BuildContext context, ImagePickerSource source)? optionBuilder,
  }) {
    return MaxUIBottomSheet.show<ImagePickerSource?>(
      context: context,
      title: title,
      titleWidget: titleWidget,
      maxHeight: maxHeight,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      contentPadding: contentPadding ?? const EdgeInsets.all(16),
      showCloseButton: showCloseButton,
      onClosed: onClosed,
      child: _AdvancedImagePickerContent(
        onSourceSelected: onSourceSelected,
        showCamera: showCamera,
        showGallery: showGallery,
        cameraIcon: cameraIcon,
        galleryIcon: galleryIcon,
        cameraLeading: cameraLeading,
        galleryLeading: galleryLeading,
        cameraLabel: cameraLabel,
        cameraDescription: cameraDescription,
        galleryLabel: galleryLabel,
        galleryDescription: galleryDescription,
        optionStyle: optionStyle,
        optionSpacing: optionSpacing,
        optionBuilder: optionBuilder,
      ),
    );
  }
}

class _ImagePickerSheetContent extends StatelessWidget {
  final Function(ImagePickerSource) onSourceSelected;
  final String cameraLabel;
  final String cameraDescription;
  final String galleryLabel;
  final String galleryDescription;
  final MaxUIImagePickerOptionStyle optionStyle;
  final double optionSpacing;

  const _ImagePickerSheetContent({
    required this.onSourceSelected,
    required this.cameraLabel,
    required this.cameraDescription,
    required this.galleryLabel,
    required this.galleryDescription,
    required this.optionStyle,
    required this.optionSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MaxUIImagePickerOption(
          icon: Icons.camera_alt,
          label: cameraLabel,
          description: cameraDescription,
          style: optionStyle,
          onTap: () {
            Navigator.pop(context);
            onSourceSelected(ImagePickerSource.camera);
          },
        ),
        SizedBox(height: optionSpacing),
        MaxUIImagePickerOption(
          icon: Icons.image,
          label: galleryLabel,
          description: galleryDescription,
          style: optionStyle,
          onTap: () {
            Navigator.pop(context);
            onSourceSelected(ImagePickerSource.gallery);
          },
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _AdvancedImagePickerContent extends StatelessWidget {
  final Function(ImagePickerSource) onSourceSelected;
  final bool showCamera;
  final bool showGallery;
  final IconData? cameraIcon;
  final IconData? galleryIcon;
  final Widget? cameraLeading;
  final Widget? galleryLeading;
  final String cameraLabel;
  final String cameraDescription;
  final String galleryLabel;
  final String galleryDescription;
  final MaxUIImagePickerOptionStyle optionStyle;
  final double optionSpacing;
  final Widget Function(BuildContext context, ImagePickerSource source)? optionBuilder;

  const _AdvancedImagePickerContent({
    required this.onSourceSelected,
    required this.showCamera,
    required this.showGallery,
    this.cameraIcon,
    this.galleryIcon,
    this.cameraLeading,
    this.galleryLeading,
    required this.cameraLabel,
    required this.cameraDescription,
    required this.galleryLabel,
    required this.galleryDescription,
    required this.optionStyle,
    required this.optionSpacing,
    this.optionBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showCamera)
          _buildOption(
            context,
            source: ImagePickerSource.camera,
            icon: cameraIcon ?? Icons.camera_alt,
            leading: cameraLeading,
            label: cameraLabel,
            description: cameraDescription,
          ),
        if (showCamera && showGallery) SizedBox(height: optionSpacing),
        if (showGallery)
          _buildOption(
            context,
            source: ImagePickerSource.gallery,
            icon: galleryIcon ?? Icons.image,
            leading: galleryLeading,
            label: galleryLabel,
            description: galleryDescription,
          ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required ImagePickerSource source,
    required IconData icon,
    Widget? leading,
    required String label,
    required String description,
  }) {
    if (optionBuilder != null) {
      return GestureDetector(
        onTap: () {
          Navigator.pop(context);
          onSourceSelected(source);
        },
        child: optionBuilder!(context, source),
      );
    }

    return MaxUIImagePickerOption(
      icon: icon,
      leading: leading,
      label: label,
      description: description,
      style: optionStyle,
      onTap: () {
        Navigator.pop(context);
        onSourceSelected(source);
      },
    );
  }
}

/// Public option row — reusable outside the sheet.
class MaxUIImagePickerOption extends StatelessWidget {
  final IconData icon;
  final Widget? leading;
  final String label;
  final String description;
  final VoidCallback onTap;
  final MaxUIImagePickerOptionStyle style;

  const MaxUIImagePickerOption({
    super.key,
    required this.icon,
    this.leading,
    required this.label,
    required this.description,
    required this.onTap,
    this.style = const MaxUIImagePickerOptionStyle(),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.primaryColor;
    final borderCol = style.borderColor ?? Colors.grey.shade200;
    final iconBg = style.iconBackgroundColor ?? primary.withValues(alpha: 0.1);
    final iconCol = style.iconColor ?? primary;
    final trailCol = style.trailingIconColor ?? Colors.grey.shade400;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(style.borderRadius),
        splashColor: style.splashColor ?? primary.withValues(alpha: 0.1),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(style.borderRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: style.padding,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                border: Border.all(color: borderCol, width: style.borderWidth),
                borderRadius: BorderRadius.circular(style.borderRadius),
              ),
              child: Row(
            children: [
              leading ??
                  Container(
                    width: style.iconContainerSize,
                    height: style.iconContainerSize,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius:
                          BorderRadius.circular(style.borderRadius),
                    ),
                    child: Icon(icon, color: iconCol, size: style.iconSize),
                  ),
              SizedBox(width: style.spacing),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: style.labelStyle ??
                          theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: style.descriptionStyle ??
                          theme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                style.trailingIcon,
                color: trailCol,
                size: style.trailingIconSize,
              ),
            ],
          ),
        ),
      ),
    ),
  ),
);
  }
}

class ImagePickerHelper {
  static Future<String?> pickImage({
    required ImagePickerSource source,
  }) async {
    switch (source) {
      case ImagePickerSource.camera:
        return _pickFromCamera();
      case ImagePickerSource.gallery:
        return _pickFromGallery();
    }
  }

  static Future<String?> _pickFromCamera() async => null;
  static Future<String?> _pickFromGallery() async => null;
}
