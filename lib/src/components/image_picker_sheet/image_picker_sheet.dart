import 'package:flutter/material.dart';
import '../bottom_sheet/custom_bottom_sheet.dart';

/// Enum for image picker source selection
enum ImagePickerSource {
  /// Pick image from camera
  camera,

  /// Pick image from gallery/photo library
  gallery,
}

/// A UI-only image picker bottom sheet
///
/// This widget provides a visual interface for selecting image source
/// (camera or gallery). The actual image picking logic is handled by
/// the callback, allowing for flexible integration with different
/// image picker packages (image_picker, multi_image_picker, etc.)
///
/// This structure allows for easy conversion to a native plugin later
/// using MethodChannel by moving the selection logic to native code.
///
/// Example:
/// ```dart
/// MaxUIImagePickerSheet.show(
///   context: context,
///   onSourceSelected: (source) {
///     if (source == ImagePickerSource.camera) {
///       // Open camera
///     } else {
///       // Open gallery
///     }
///   },
/// )
/// ```
class MaxUIImagePickerSheet {
  /// Show the image picker bottom sheet
  static Future<ImagePickerSource?> show({
    required BuildContext context,
    required Function(ImagePickerSource) onSourceSelected,
    String title = 'Pick Image',
    VoidCallback? onClosed,
    double maxHeight = 0.5,
  }) {
    return MaxUIBottomSheet.show<ImagePickerSource?>(
      context: context,
      title: title,
      maxHeight: maxHeight,
      onClosed: onClosed,
      child: _ImagePickerSheetContent(
        onSourceSelected: onSourceSelected,
      ),
    );
  }

  /// Show a custom image picker sheet with more options
  static Future<ImagePickerSource?> showAdvanced({
    required BuildContext context,
    required Function(ImagePickerSource) onSourceSelected,
    String title = 'Select Source',
    bool showCamera = true,
    bool showGallery = true,
    VoidCallback? onClosed,
    double maxHeight = 0.5,
    IconData? cameraIcon,
    IconData? galleryIcon,
  }) {
    return MaxUIBottomSheet.show<ImagePickerSource?>(
      context: context,
      title: title,
      maxHeight: maxHeight,
      onClosed: onClosed,
      child: _AdvancedImagePickerContent(
        onSourceSelected: onSourceSelected,
        showCamera: showCamera,
        showGallery: showGallery,
        cameraIcon: cameraIcon,
        galleryIcon: galleryIcon,
      ),
    );
  }
}

/// Content widget for basic image picker sheet
class _ImagePickerSheetContent extends StatelessWidget {
  final Function(ImagePickerSource) onSourceSelected;

  const _ImagePickerSheetContent({
    required this.onSourceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ImagePickerOption(
          icon: Icons.camera_alt,
          label: 'Take Photo',
          description: 'Use your camera',
          onTap: () {
            Navigator.pop(context);
            onSourceSelected(ImagePickerSource.camera);
          },
        ),
        const SizedBox(height: 8),
        _ImagePickerOption(
          icon: Icons.image,
          label: 'Choose from Gallery',
          description: 'Select from your photos',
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

/// Content widget for advanced image picker sheet
class _AdvancedImagePickerContent extends StatelessWidget {
  final Function(ImagePickerSource) onSourceSelected;
  final bool showCamera;
  final bool showGallery;
  final IconData? cameraIcon;
  final IconData? galleryIcon;

  const _AdvancedImagePickerContent({
    required this.onSourceSelected,
    required this.showCamera,
    required this.showGallery,
    this.cameraIcon,
    this.galleryIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showCamera)
          _ImagePickerOption(
            icon: cameraIcon ?? Icons.camera_alt,
            label: 'Take Photo',
            description: 'Capture a new photo',
            onTap: () {
              Navigator.pop(context);
              onSourceSelected(ImagePickerSource.camera);
            },
          ),
        if (showCamera && showGallery) const SizedBox(height: 8),
        if (showGallery)
          _ImagePickerOption(
            icon: galleryIcon ?? Icons.image,
            label: 'Choose from Gallery',
            description: 'Select existing photo',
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

/// Individual option widget for image picker
class _ImagePickerOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final String description;
  final VoidCallback onTap;

  const _ImagePickerOption({
    required this.icon,
    required this.label,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        splashColor: theme.primaryColor.withOpacity(0.1),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade200,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              // Icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: theme.primaryColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              // Arrow
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey.shade400,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Image picker helper service for managing source selection callbacks
class ImagePickerHelper {
  /// Handle image source selection
  /// Extend this class to add platform-specific image picker implementations
  static Future<String?> pickImage({
    required ImagePickerSource source,
  }) async {
    // This is a placeholder for the actual image picking logic
    // In a real implementation, this would call:
    // - For camera: Use image_picker package or native MethodChannel
    // - For gallery: Use image_picker package or native MethodChannel
    // 
    // Future refactoring can move this to a native plugin using MethodChannel

    switch (source) {
      case ImagePickerSource.camera:
        return _pickFromCamera();
      case ImagePickerSource.gallery:
        return _pickFromGallery();
    }
  }

  /// Placeholder for camera image picking
  static Future<String?> _pickFromCamera() async {
    // TODO: Implement camera image picking
    // return await ImagePicker().pickImage(source: ImageSource.camera);
    return null;
  }

  /// Placeholder for gallery image picking
  static Future<String?> _pickFromGallery() async {
    // TODO: Implement gallery image picking
    // return await ImagePicker().pickImage(source: ImageSource.gallery);
    return null;
  }
}
