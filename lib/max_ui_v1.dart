/// Max UI V1 - A production-ready Flutter UI component library
///
/// This library provides a collection of reusable, theme-aware UI components
/// built following clean architecture principles and pub.dev standards.
///
/// ## Features
/// - Custom AppBar with flexible configuration
/// - Custom Snackbar system with multiple variants
/// - Generic Dropdown widget with custom builders
/// - Reusable Container widgets with shadows and gradients
/// - Modal Bottom Sheet implementation
/// - Image Picker UI (UI-only, ready for native plugin conversion)
/// - Text field, labeled dropdown field, and bottom navigation bar
///
/// ## Getting Started
/// Import the library:
/// ```dart
/// import 'package:max_ui_v1/max_ui_v1.dart';
/// ```
///
/// Then use the components:
/// ```dart
/// MaxUIAppBar(
///   title: 'My App',
///   actions: [IconButton(icon: Icon(Icons.search), onPressed: () {})],
/// )
/// ```
///
/// See the example app for more detailed usage examples.
library max_ui_v1;

// Export components
export 'src/components/appbar/appbar.dart';
export 'src/components/snackbar/snackbar.dart';
export 'src/components/dropdown/dropdown.dart';
export 'src/components/container/container.dart';
export 'src/components/bottom_sheet/bottom_sheet.dart';
export 'src/components/image_picker_sheet/image_picker.dart';
export 'src/components/text_field/text_field.dart';
export 'src/components/dropdown_field/dropdown_field.dart';
export 'src/components/bottom_nav/bottom_nav.dart';
export 'src/theme/max_ui_colors.dart';
export 'src/widgets/character_based_marquee.dart';
