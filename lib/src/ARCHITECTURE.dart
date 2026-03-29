/// Max UI V1 Package Architecture Documentation
///
/// This document describes the complete structure and organization
/// of the Max UI V1 package following clean architecture principles.
///
/// ## Directory Structure
///
/// ```
/// max_ui_v1/
/// ├── lib/
/// │   ├── max_ui_v1.dart                 # Main library export file
/// │   ├── main.dart                      # Example application
/// │   └── src/
/// │       └── components/                # All UI components
/// │           ├── appbar/
/// │           │   ├── custom_app_bar.dart
/// │           │   └── appbar.dart        # Export file
/// │           ├── snackbar/
/// │           │   ├── custom_snackbar.dart
/// │           │   └── snackbar.dart      # Export file
/// │           ├── dropdown/
/// │           │   ├── custom_dropdown.dart
/// │           │   └── dropdown.dart      # Export file
/// │           ├── container/
/// │           │   ├── custom_container.dart
/// │           │   └── container.dart     # Export file
/// │           ├── bottom_sheet/
/// │           │   ├── custom_bottom_sheet.dart
/// │           │   └── bottom_sheet.dart  # Export file
/// │           └── image_picker_sheet/
/// │               ├── image_picker_sheet.dart
/// │               └── image_picker.dart  # Export file
/// ├── test/
/// │   └── components/
/// │       ├── app_bar_test.dart
/// │       ├── container_test.dart
/// │       └── dropdown_test.dart
/// ├── pubspec.yaml
/// ├── analysis_options.yaml
/// ├── README.md
/// └── max_ui_v1.iml
/// ```
///
/// ## Component Architecture
///
/// Each component follows a consistent structure:
///
/// ### 1. Main Implementation (custom_component.dart)
/// - Contains the primary widget(s)
/// - Includes detailed documentation comments
/// - All parameters are explicitly documented
/// - Examples provided in doc comments
/// - Full null safety support
///
/// ### 2. Export File (component.dart)
/// - Re-exports all public APIs from custom_component.dart
/// - Ensures clean import paths (e.g., `export 'custom_dropdown.dart'`)
/// - Hides internal implementation details
///
/// ### 3. Widget Tests (component_test.dart)
/// - Tests all major functionality
/// - Verifies parameter behavior
/// - Tests callbacks and user interactions
/// - Located in `/test/components/`
///
/// ## Component Overview
///
/// ### MaxUIAppBar
/// - Location: `lib/src/components/appbar/`
/// - Purpose: Flexible, theme-aware app bar replacement
/// - Features:
///   - Custom title, leading, and actions
///   - Dynamic height and styling
///   - Shadow and gradient support
///   - Optional title tap callback
/// - Key Classes: `MaxUIAppBar`
/// - Tests: `test/components/app_bar_test.dart`
///
/// ### MaxUISnackbar
/// - Location: `lib/src/components/snackbar/`
/// - Purpose: Custom styled snackbar with variants
/// - Features:
///   - 4 predefined types (success, error, warning, info)
///   - Icons and colors based on type
///   - Floating behavior with custom border radius
///   - Static convenience methods
/// - Key Classes: `MaxUISnackbar`, `SnackbarType` enum
/// - Tests: Tested through example app
///
/// ### MaxUIDropdown
/// - Location: `lib/src/components/dropdown/`
/// - Purpose: Generic dropdown with custom builders
/// - Features:
///   - Generic type support (works with any type)
///   - Custom item builder support
///   - Custom selected item builder
///   - Theme-aware styling
///   - Border and color customization
/// - Key Classes: `MaxUIDropdown<T>`, `MaxUIDropdownItem<T>`
/// - Tests: `test/components/dropdown_test.dart`
///
/// ### MaxUIContainer Variants
/// - Location: `lib/src/components/container/`
/// - Purpose: Reusable container widgets with styling
/// - Components:
///   1. **MaxUIContainer** - Base container with shadows/gradients
///   2. **MaxUICard** - Elevated card variant with optional ripple
///   3. **MaxUIGradientContainer** - Specialized gradient container
/// - Features:
///   - Configurable shadows, gradients, borders
///   - Optional tap callbacks
///   - Theme integration
///   - Size customization
/// - Key Classes: `MaxUIContainer`, `MaxUICard`, `MaxUIGradientContainer`
/// - Tests: `test/components/container_test.dart`
///
/// ### MaxUIBottomSheet
/// - Location: `lib/src/components/bottom_sheet/`
/// - Purpose: Reusable modal bottom sheet
/// - Features:
///   - Drag indicator support
///   - Optional header with close button
///   - Scroll support for content
///   - Animation configuration
///   - Two APIs: simple and builder-based
/// - Key Classes: `MaxUIBottomSheet`, `MaxUIBottomSheetBuilder`
/// - Tests: Tested through example app and image picker
///
/// ### MaxUIImagePickerSheet
/// - Location: `lib/src/components/image_picker_sheet/`
/// - Purpose: UI-only image picker (ready for plugin conversion)
/// - Features:
///   - Two source options (camera, gallery)
///   - Basic and advanced variants
///   - Callback-based source selection
///   - Designed for MethodChannel future migration
///   - Reuses MaxUIBottomSheet internally
/// - Key Classes: `MaxUIImagePickerSheet`, `ImagePickerSource` enum, `ImagePickerHelper`
/// - Tests: Tested through example app
///
/// ## Code Quality Standards
///
/// ### Documentation
/// - All public classes have documentation comments
/// - All public methods have parameter documentation
/// - Usage examples in documentation
/// - Architecture decisions documented
///
/// ### Null Safety
/// - Full null-safety enabled in pubspec.yaml
/// - All nullable parameters clearly marked with `?`
/// - Proper null checking in implementations
///
/// ### Theme Integration
/// ```dart
/// final theme = Theme.of(context);
/// final bgColor = backgroundColor ?? theme.scaffoldBackgroundColor;
/// ```
///
/// ### No Hardcoded Values
/// - All colors, sizes, and text are configurable
/// - Sensible defaults that respect theme
/// - Example defaults:
///   - borderRadius: 12.0
///   - padding: EdgeInsets.all(16.0)
///   - elevation: 2.0
///
/// ### Clean Architecture Principles Applied
/// 1. **Separation of Concerns**
///    - Each component has single responsibility
///    - Independent implementation folders
///    - Minimal inter-component dependencies
///
/// 2. **Dependency Inversion**
///    - Generic types instead of specific implementations
///    - Callbacks for external logic (image picker)
///    - Theme.of(context) for styling
///
/// 3. **Open/Closed Principle**
///    - Components are open for extension (custom builders)
///    - Closed for modification (stable public API)
///
/// 4. **Single Responsibility**
///    - AppBar: only handles app bar UI
///    - Snackbar: only handles notifications
///    - Dropdown: only handles selection UI
///    - etc.
///
/// ## Testing Strategy
///
/// ### Unit Test Coverage
/// - Widget rendering tests
/// - Parameter validation
/// - Callback verification
/// - State management tests
/// - Theme integration tests
///
/// ### Test Structure
/// ```
/// test/
/// ├── components/
/// │   ├── app_bar_test.dart
/// │   ├── container_test.dart
/// │   └── dropdown_test.dart
/// ```
///
/// ### Running Tests
/// ```bash
/// # Run all tests
/// flutter test
///
/// # Run specific test file
/// flutter test test/components/app_bar_test.dart
///
/// # Run with coverage
/// flutter test --coverage
/// ```
///
/// ## Export Strategy
///
/// ### Main Library Export (max_ui_v1.dart)
/// ```dart
/// export 'src/components/appbar/appbar.dart';
/// export 'src/components/snackbar/snackbar.dart';
/// export 'src/components/dropdown/dropdown.dart';
/// export 'src/components/container/container.dart';
/// export 'src/components/bottom_sheet/bottom_sheet.dart';
/// export 'src/components/image_picker_sheet/image_picker.dart';
/// ```
///
/// ### Usage
/// ```dart
/// import 'package:max_ui_v1/max_ui_v1.dart';
/// // All components available
/// ```
///
/// ## Future Enhancement Path
///
/// ### Image Picker Plugin Conversion
/// Current structure allows easy migration:
///
/// 1. **Phase 1** (Current):
///    - UI-only implementation
///    - Simple callback-based selection
///    - `ImagePickerHelper` placeholder
///
/// 2. **Phase 2** (Future Plugin):
///    - Add native Android/iOS code
///    - Implement via MethodChannel in `ImagePickerHelper`
///    - Keep UI and public API unchanged
///    - Automatically becomes true native plugin
///
/// ### Other Future Components
/// - Additional button variants
/// - Dialog variants
/// - Date/Time pickers
/// - Chip and tag widgets
/// - Custom switches/checkboxes
/// - Pagination widgets
/// - Search bar widgets
///
/// ## Dependencies
///
/// ### Required
/// - flutter: SDK
/// - cupertino_icons: ^1.0.8 (for iOS icons)
///
/// ### Development
/// - flutter_test: SDK
/// - flutter_lints: ^6.0.0 (code quality)
///
/// ### No Third-Party UI Dependencies
/// - All components built using Flutter widgets
/// - Fully customizable without external packages
/// - Easy to maintain and update
///
/// ## Versioning Strategy
///
/// - **v1.0.0**: Initial release with 6 main components
/// - **v1.x.x**: Bug fixes and minor improvements
/// - **v2.0.0**: Major refactoring or new architecture
/// - Follows semantic versioning
///
/// ## Performance Considerations
///
/// 1. **Stateful Widgets**: Used only when necessary
///    - MaxUIDropdown: for state management
///    - Others: stateless for performance
///
/// 2. **Rebuild Optimization**:
///    - Const constructors where possible
///    - Proper widget composition
///    - Callback efficiency
///
/// 3. **Memory Usage**:
///    - No large assets embedded
///    - Icons loaded from Flutter's Material set
///    - Minimal widget tree overhead
///
/// ## Accessibility Features
///
/// Current Implementation:
/// - Proper icon usage
/// - Text contrast considerations
/// - Touch target sizes follow Material guidelines
///
/// Future Improvements:
/// - Semantic labels
/// - Screen reader support
/// - Keyboard navigation
/// - Focus management
///
/// ## Maintenance & Support
///
/// ### Testing Commands
/// ```bash
/// # Analyze code
/// flutter analyze
///
/// # Run tests
/// flutter test
///
/// # Format code
/// dart format lib test
///
/// # Get dependencies
/// flutter pub get
/// ```
///
/// ### Code Style
/// - Using Dart conventions
/// - Following Flutter best practices
/// - Google Dart style guide compliance
///
/// ### Contributing Guide
/// When adding new components:
/// 1. Create folder in `lib/src/components/`
/// 2. Implement in `custom_*.dart` file
/// 3. Create export file `*.dart`
/// 4. Add documentation with examples
/// 5. Create tests in `test/components/`
/// 6. Add to main library export
/// 7. Update example app
/// 8. Update README.md

library max_ui_v1_docs;
