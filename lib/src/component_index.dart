/// Component Index and Quick Reference
///
/// This file serves as a quick reference guide for all available components
/// in the Max UI V1 package. Import this for easy access to all widgets.

// ============================================================================
// COMPONENT EXPORTS
// ============================================================================
library max_ui_v1_component_index;

export 'components/appbar/appbar.dart';
export 'components/snackbar/snackbar.dart';
export 'components/dropdown/dropdown.dart';
export 'components/container/container.dart';
export 'components/bottom_sheet/bottom_sheet.dart';
export 'components/image_picker_sheet/image_picker.dart';
export 'components/text_field/text_field.dart';
export 'components/dropdown_field/dropdown_field.dart';
export 'components/bottom_nav/bottom_nav.dart';
export 'theme/max_ui_colors.dart';
export 'widgets/character_based_marquee.dart';

// ============================================================================
// QUICK REFERENCE GUIDE
// ============================================================================

/// # MaxUIAppBar
/// A flexible, theme-aware app bar replacement with support for custom
/// title, leading widget, and actions.
///
/// **Usage:**
/// ```dart
/// appBar: MaxUIAppBar(
///   title: 'My App',
///   actions: [IconButton(icon: Icon(Icons.search), onPressed: () {})],
/// ),
/// ```
///
/// **Key Features:**
/// - Custom title, leading, and actions
/// - Dynamic height and styling
/// - Shadow, gradient, and border support
/// - Optional title tap callback
/// - Seamless theme integration

/// # MaxUISnackbar (Static Service)
/// A custom styled snackbar system with 4 built-in variants and static
/// convenience methods.
///
/// **Usage:**
/// ```dart
/// MaxUISnackbar.success(context: context, message: 'Done!');
/// MaxUISnackbar.error(context: context, message: 'Error!');
/// MaxUISnackbar.warning(context: context, message: 'Careful!');
/// MaxUISnackbar.info(context: context, message: 'Info');
/// ```
///
/// **Key Features:**
/// - 4 predefined types with automatic styling
/// - Icons and colors included
/// - Floating behavior with rounded corners
/// - Customizable duration and appearance

/// # MaxUIDropdown<T>
/// A generic dropdown widget with full type support and custom builders.
///
/// **Usage:**
/// ```dart
/// MaxUIDropdown<String>(
///   items: ['Option 1', 'Option 2', 'Option 3'],
///   value: selectedValue,
///   onChanged: (value) { setState(() => selectedValue = value); },
/// )
/// ```
///
/// **Key Features:**
/// - Generic type support (any type T)
/// - Custom item and selected item builders
/// - Theme-aware styling
/// - Configurable borders and colors
/// - Enable/disable state management

/// # MaxUIContainer Family
/// A set of reusable container widgets with various styling options.
///
/// **Basic Container (MaxUIContainer):**
/// ```dart
/// MaxUIContainer(
///   backgroundColor: Colors.white,
///   showShadow: true,
///   borderRadius: 12,
///   child: Text('Hello'),
/// )
/// ```
///
/// **Card Variant (MaxUICard):**
/// ```dart
/// MaxUICard(
///   elevation: 2,
///   onTap: () { /* handle tap */ },
///   child: Column(children: [...]),
/// )
/// ```
///
/// **Gradient Variant (MaxUIGradientContainer):**
/// ```dart
/// MaxUIGradientContainer(
///   gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
///   child: Text('Gradient Background'),
/// )
/// ```
///
/// **Key Features:**
/// - All variants support shadows and gradients
/// - Custom padding, margins, and borders
/// - Optional tap callbacks
/// - Full theme integration
/// - Size customization

/// # MaxUIBottomSheet (Static Service)
/// An easy-to-use modal bottom sheet with drag support and animation.
///
/// **Basic Usage:**
/// ```dart
/// MaxUIBottomSheet.show(
///   context: context,
///   title: 'Select Option',
///   child: Column(children: [...]),
/// )
/// ```
///
/// **Advanced Usage:**
/// ```dart
/// MaxUIBottomSheetBuilder.showCustom(
///   context: context,
///   builder: (context) => MyCustomContent(),
/// )
/// ```
///
/// **Key Features:**
/// - Drag indicator and header with close button
/// - Scrollable content support
/// - Customizable height and animation
/// - Disable drag or dismiss if needed

/// # MaxUIImagePickerSheet & ImagePickerSource
/// A UI-only image picker with camera and gallery options. Designed for
/// easy conversion to native plugin using MethodChannel.
///
/// **Basic Usage:**
/// ```dart
/// MaxUIImagePickerSheet.show(
///   context: context,
///   onSourceSelected: (source) {
///     if (source == ImagePickerSource.camera) {
///       // Pick from camera
///     } else {
///       // Pick from gallery
///     }
///   },
/// )
/// ```
///
/// **Advanced Usage:**
/// ```dart
/// MaxUIImagePickerSheet.showAdvanced(
///   context: context,
///   showCamera: true,
///   showGallery: true,
///   onSourceSelected: (source) { /* handle */ },
/// )
/// ```
///
/// **Key Features:**
/// - Two source options (camera and gallery)
/// - Beautiful UI with icons and descriptions
/// - Ready for native plugin migration
/// - Callback-based selection
/// - ImagePickerHelper for future extensions

// ============================================================================
// ENUMS
// ============================================================================

/// [SnackbarType] - Defines the type of snackbar to display
/// - success: Green success notification
/// - error: Red error notification
/// - warning: Orange/yellow warning notification
/// - info: Blue information notification

/// [ImagePickerSource] - Image selection source
/// - camera: Select from device camera
/// - gallery: Select from photo gallery

// ============================================================================
// THEME INTEGRATION
// ============================================================================

/// All components automatically use the current theme colors when not
/// explicitly specified:
///
/// - Primary color for accents and interactive elements
/// - Primary text color for text
/// - Scaffold background for container backgrounds
/// - Divider color for borders
///
/// Example of theme setup:
/// ```dart
/// MaterialApp(
///   theme: ThemeData(
///     colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
///     useMaterial3: true,
///   ),
///   home: MyScreen(),
/// )
/// ```

// ============================================================================
// IMPORT PATTERN
// ============================================================================

/// Option 1: Import everything
/// ```dart
/// import 'package:max_ui_v1/max_ui_v1.dart';
/// ```
///
/// Option 2: Import specific components
/// ```dart
/// import 'package:max_ui_v1/src/components/appbar/appbar.dart';
/// import 'package:max_ui_v1/src/components/snackbar/snackbar.dart';
/// ```

// ============================================================================
// COMMON PATTERNS
// ============================================================================

/// ### Pattern 1: Complete App with All Components
/// ```dart
/// class MyApp extends StatefulWidget {
///   @override
///   State<MyApp> createState() => _MyAppState();
/// }
///
/// class _MyAppState extends State<MyApp> {
///   String? _selectedOption;
///
///   @override
///   Widget build(BuildContext context) {
///     return Scaffold(
///       appBar: MaxUIAppBar(
///         title: 'My App',
///         actions: [
///           IconButton(icon: Icon(Icons.menu), onPressed: () {})
///         ],
///       ),
///       body: ListView(
///         padding: EdgeInsets.all(16),
///         children: [
///           MaxUIDropdown<String>(
///             items: ['Option 1', 'Option 2'],
///             value: _selectedOption,
///             onChanged: (v) => setState(() => _selectedOption = v),
///           ),
///           MaxUICard(
///             child: Text('Card content'),
///             onTap: () => MaxUISnackbar.info(
///               context: context,
///               message: 'Card tapped',
///             ),
///           ),
///         ],
///       ),
///     );
///   }
/// }
/// ```
///
/// ### Pattern 2: Bottom Sheet with Options
/// ```dart
/// void showOptions() {
///   MaxUIBottomSheet.show(
///     context: context,
///     title: 'Choose Action',
///     child: Column(
///       mainAxisSize: MainAxisSize.min,
///       children: [
///         ListTile(
///           title: Text('Option 1'),
///           onTap: () {
///             Navigator.pop(context);
///             MaxUISnackbar.info(context: context, message: 'Option 1');
///           },
///         ),
///       ],
///     ),
///   );
/// }
/// ```
///
/// ### Pattern 3: Image Picker Integration
/// ```dart
/// void pickImage() async {
///   final source = await MaxUIImagePickerSheet.show(
///     context: context,
///     onSourceSelected: (source) {
///       if (source == ImagePickerSource.camera) {
///         pickFromCamera();
///       } else {
///         pickFromGallery();
///       }
///     },
///   );
/// }
/// ```

// ============================================================================
// ERROR HANDLING & BEST PRACTICES
// ============================================================================

/// ### Best Practice 1: Always use Theme Colors
/// ✓ Good - Respects user's theme
/// ```dart
/// MaxUIContainer(
///   backgroundColor: Colors.white,
///   child: Text('Content'),
/// )
/// ```
///
/// ✗ Avoid - Hardcoded colors
/// ```dart
/// Container(color: Colors.white, child: Text('Bad'))
/// ```
///
/// ### Best Practice 2: Provide User Feedback
/// ✓ Good - Shows feedback
/// ```dart
/// onPressed: () {
///   performAction();
///   MaxUISnackbar.success(
///     context: context,
///     message: 'Action completed!',
///   );
/// }
/// ```
///
/// ### Best Practice 3: Use Const Where Possible
/// ✓ Good - Performance optimization
/// ```dart
/// const MaxUIContainer(
///   child: Text('Optimized'),
/// )
/// ```
///
/// ### Best Practice 4: Null Safe Parameter Handling
/// ✓ Good - Handles null safely
/// ```dart
/// MaxUIDropdown<String>(
///   items: items ?? [],
///   value: selectedValue,
///   onChanged: (value) { /* ... */ },
/// )
/// ```

// ============================================================================
// DOCUMENTATION & HELP
// ============================================================================

/// For complete documentation, see:
/// - README.md: Full component reference and usage guide
/// - lib/src/ARCHITECTURE.dart: Detailed architecture documentation
/// - lib/main.dart: Complete working example with all components
/// - test/components/: Test files showing component usage
///
/// For bug reports or feature requests:
/// 1. Check the example app for usage patterns
/// 2. Review component documentation comments
/// 3. Run tests to verify component behavior

// ============================================================================
// MIGRATION GUIDE: FROM FLUTTER DEFAULT TO MAX UI
// ============================================================================

/// ### AppBar Migration
/// Before:
/// ```dart
/// appBar: AppBar(title: Text('My App'))
/// ```
///
/// After:
/// ```dart
/// appBar: MaxUIAppBar(title: 'My App')
/// ```
///
/// ### SnackBar Migration
/// Before:
/// ```dart
/// ScaffoldMessenger.of(context).showSnackBar(
///   SnackBar(content: Text('Message'))
/// )
/// ```
///
/// After:
/// ```dart
/// MaxUISnackbar.info(context: context, message: 'Message')
/// ```
///
/// ### Container Migration
/// Before:
/// ```dart
/// Container(
///   color: Colors.white,
///   padding: EdgeInsets.all(16),
///   child: Text('Content'),
/// )
/// ```
///
/// After:
/// ```dart
/// MaxUIContainer(
///   backgroundColor: Colors.white,
///   child: Text('Content'),
/// )
/// ```

