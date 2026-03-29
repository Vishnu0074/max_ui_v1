# Max UI V1

A production-ready Flutter UI component library following **clean architecture** principles and **pub.dev** standards.

## Features

- 📱 **Custom AppBar** - Flexible, theme-aware app bar with dynamic sizing
- 🔔 **Custom Snackbar System** - Multiple variants (success, error, warning, info)
- 📋 **Generic Dropdown Widget** - Reusable dropdown with custom builders
- 📦 **Reusable Containers** - Container variants with shadows, gradients, and borders
- 📄 **Modal Bottom Sheets** - Easy-to-use bottom sheet implementation
- 📸 **Image Picker UI** - UI-only component, ready for native plugin conversion
- ✅ **Full Null Safety** - Dart 3.0+ compatible
- 🎨 **Theme Aware** - Seamlessly integrates with Material Design 3
- 🧪 **Well Tested** - Includes widget tests for all components

## Installation

Add this to your package's `pubspec.yaml`:

```yaml
dependencies:
  max_ui_v1:
    path: ../max_ui_v1  # or from pub.dev when published
```

Then run: `flutter pub get`

## Project Structure

```
lib/
├── max_ui_v1.dart                    # Main library export
└── src/
    └── components/
        ├── appbar/                   # Custom AppBar
        ├── snackbar/                 # Snackbar system
        ├── dropdown/                 # Dropdown widget
        ├── container/                # Container variants
        ├── bottom_sheet/             # Bottom sheet
        └── image_picker_sheet/       # Image picker UI
test/
├── components/
    ├── app_bar_test.dart
    ├── container_test.dart
    └── dropdown_test.dart
example/
└── lib/main.dart                     # Complete demo app
```

## Usage Examples

### 1. Custom AppBar

```dart
import 'package:max_ui_v1/max_ui_v1.dart';

Scaffold(
  appBar: MaxUIAppBar(
    title: 'My App',
    actions: [
      IconButton(icon: Icon(Icons.search), onPressed: () {}),
    ],
    backgroundColor: Colors.blue,
    titleColor: Colors.white,
    showShadow: true,
  ),
  body: const SizedBox(),
);
```

**Parameters:**
- `title` - App bar title (required)
- `leading` - Widget on the left side
- `actions` - List of widgets on the right side
- `height` - Custom height (default: 56)
- `backgroundColor` - Background color
- `titleColor` - Title text color
- `showShadow` - Show shadow below app bar
- `elevation` - Shadow depth (default: 2)
- `centerTitle` - Center the title
- `onTitleTap` - Callback when title is tapped

---

### 2. Snackbar System

```dart
// Success snackbar
MaxUISnackbar.success(
  context: context,
  message: 'Action completed!',
);

// Error snackbar
MaxUISnackbar.error(
  context: context,
  message: 'Something went wrong!',
);

// Warning snackbar
MaxUISnackbar.warning(
  context: context,
  message: 'Please be careful!',
);

// Info snackbar
MaxUISnackbar.info(
  context: context,
  message: 'Here is some info.',
);

// Custom snackbar
MaxUISnackbar.show(
  context: context,
  message: 'Custom message',
  type: SnackbarType.success,
  duration: Duration(seconds: 5),
);
```

**Types:**
- `SnackbarType.success` - Green accent
- `SnackbarType.error` - Red accent
- `SnackbarType.warning` - Orange accent
- `SnackbarType.info` - Blue accent

---

### 3. Dropdown Widget

```dart
MaxUIDropdown<String>(
  items: ['Option 1', 'Option 2', 'Option 3'],
  value: _selectedOption,
  hint: 'Select an option',
  onChanged: (value) {
    setState(() {
      _selectedOption = value;
    });
  },
  borderRadius: 12,
  showBorder: true,
)
```

**With custom item builder:**

```dart
MaxUIDropdown<User>(
  items: users,
  value: selectedUser,
  hint: 'Select a user',
  itemBuilder: (context, user) => MaxUIDropdownItem(
    label: user.name,
    leadingIcon: Icons.person,
  ),
  onChanged: (user) {
    setState(() {
      selectedUser = user;
    });
  },
)
```

**Parameters:**
- `items` - List of dropdown items (required)
- `onChanged` - Callback when selection changes (required)
- `value` - Currently selected value
- `hint` - Hint text
- `itemBuilder` - Custom item widget builder
- `borderRadius` - Border radius (default: 12)
- `showBorder` - Show border
- `enabled` - Enable/disable dropdown

---

### 4. Container Variants

**Basic Container:**

```dart
MaxUIContainer(
  padding: EdgeInsets.all(16),
  borderRadius: 12,
  backgroundColor: Colors.white,
  showShadow: true,
  child: Text('Hello'),
)
```

**Card (Elevated):**

```dart
MaxUICard(
  padding: EdgeInsets.all(16),
  elevation: 2,
  onTap: () => print('Card tapped'),
  child: Column(
    children: [
      Text('Card Title'),
      SizedBox(height: 8),
      Text('Card content'),
    ],
  ),
)
```

**Gradient Container:**

```dart
MaxUIGradientContainer(
  gradient: LinearGradient(
    colors: [Colors.blue, Colors.purple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ),
  child: Text('Gradient Background'),
)
```

**Parameters:**
- `child` - Widget inside container (required)
- `backgroundColor` - Background color
- `backgroundGradient` - Gradient background
- `padding` - Inner padding (default: 16)
- `margin` - Outer margin
- `borderRadius` - Border radius (default: 12)
- `showShadow` - Show shadow
- `elevation` - Shadow depth (default: 2)
- `borderColor` - Border color
- `onTap` - Tap callback

---

### 5. Bottom Sheet

```dart
MaxUIBottomSheet.show(
  context: context,
  title: 'Options',
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      ListTile(
        title: Text('Option 1'),
        onTap: () => Navigator.pop(context),
      ),
      ListTile(
        title: Text('Option 2'),
        onTap: () => Navigator.pop(context),
      ),
    ],
  ),
);
```

**Custom builder:**

```dart
MaxUIBottomSheetBuilder.showCustom(
  context: context,
  maxHeight: 0.8,
  builder: (context) => MyCustomBottomSheetContent(),
);
```

**Parameters:**
- `context` - Build context (required)
- `child` - Content widget (required)
- `title` - Optional header title
- `maxHeight` - Maximum height (default: 0.9)
- `showDragIndicator` - Show drag handle
- `enableDrag` - Enable dragging

---

### 6. Image Picker Sheet

```dart
MaxUIImagePickerSheet.show(
  context: context,
  onSourceSelected: (source) {
    if (source == ImagePickerSource.camera) {
      // Open camera
      _pickFromCamera();
    } else {
      // Open gallery
      _pickFromGallery();
    }
  },
);
```

**Advanced with custom options:**

```dart
MaxUIImagePickerSheet.showAdvanced(
  context: context,
  title: 'Select Photo',
  onSourceSelected: (source) {
    debugPrint('Selected: $source');
  },
  showCamera: true,
  showGallery: true,
);
```

**Parameters:**
- `context` - Build context (required)
- `onSourceSelected` - Callback with selected source (required)
- `title` - Sheet title
- `maxHeight` - Maximum height
- `showCamera` - Show camera option
- `showGallery` - Show gallery option

---

## Architecture

### Clean Architecture Principles

- **Separation of Concerns** - Each component in its own module
- **No Hardcoded Values** - All styling is configurable
- **Theme Integration** - Uses `Theme.of(context)`
- **Reusable Components** - Generic widgets with custom builders
- **Null Safety** - Full null-safety support

### Component Structure

```
component/
├── custom_component.dart       # Main widget
├── component.dart              # Re-export
```

Each component is self-contained with:
- No dependencies on other components (except bottom sheet)
- Complete documentation comments
- Example usage in comments
- Multiple variants if applicable

---

## Testing

Run tests:

```bash
flutter test
```

Test coverage:

```bash
flutter test --coverage
```

View coverage report:

```bash
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## Theming

All components respect Material Design 3 themes:

```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
    ),
    useMaterial3: true,
  ),
  home: MyScreen(),
)
```

Components automatically use theme colors for:
- Background colors
- Text colors
- Accent colors
- Border colors

Override specific colors by passing parameters to components.

---

## Migration Path: Image Picker to Plugin

The Image Picker implementation is designed to be easily converted to a native plugin:

```dart
// Current implementation
MaxUIImagePickerSheet.show(
  context: context,
  onSourceSelected: (source) {
    // Handle selection
  },
);

// Future: Can be migrated to MethodChannel for native implementation
// while keeping the exact same UI/API
```

To convert to a plugin:
1. Create native Android/iOS code for image picking
2. Use MethodChannel in `ImagePickerHelper`
3. Keep the UI (`MaxUIImagePickerSheet`) unchanged
4. Update the backend implementation

---

## Contributing

When adding new components:

1. Create a new folder in `/lib/src/components/`
2. Implement the widget in a `custom_*.dart` file
3. Create an export file `*.dart`
4. Add documentation comments
5. Export from main library
6. Add widget tests
7. Add usage example to `main.dart`

---

## Changelog

### v1.0.0
- Initial release
- Custom AppBar
- Snackbar system with 4 variants
- Generic Dropdown widget
- Container variants (Container, Card, GradientContainer)
- Modal Bottom Sheet
- Image Picker Sheet (UI only)
- Complete documentation
- Widget tests

---

## License

This project is licensed under the MIT License - see LICENSE file for details.

---

## Example App

To run the example app:

```bash
cd .
flutter run
```

The example demonstrates all components with:
- Interactive demos
- Theme integration
- Best practices
- All available options

---

## Support

For issues, questions, or suggestions:
1. Check the example app for usage patterns
2. Review component documentation
3. Run the tests to verify component behavior

---

## Roadmap

- [ ] Additional button variants
- [ ] Toast notifications
- [ ] Dialog variants
- [ ] Date/Time pickers
- [ ] More animation options
- [ ] Accessibility improvements
- [ ] Performance optimizations
