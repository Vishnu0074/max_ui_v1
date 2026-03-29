# Max UI V1 - Quick Start Guide

## 🚀 5-Minute Setup

### Step 1: Verify Installation
```bash
flutter pub get
flutter analyze
```

### Step 2: Run the Example App
```bash
flutter run
```

You should see the demo app with all components in action!

### Step 3: Import in Your App
```dart
import 'package:max_ui_v1/max_ui_v1.dart';
```

---

## 📱 Component Quick Reference

### AppBar
```dart
Scaffold(
  appBar: MaxUIAppBar(
    title: 'My App',
    actions: [
      IconButton(icon: Icon(Icons.search), onPressed: () {})
    ],
  ),
  body: const SizedBox(),
);
```

### Snackbar
```dart
// Success
MaxUISnackbar.success(
  context: context,
  message: 'Done!',
);

// Error
MaxUISnackbar.error(
  context: context,
  message: 'Error occurred!',
);

// Warning
MaxUISnackbar.warning(
  context: context,
  message: 'Be careful!',
);

// Info
MaxUISnackbar.info(
  context: context,
  message: 'Information',
);
```

### Dropdown
```dart
String? selectedValue;

MaxUIDropdown<String>(
  items: ['Option 1', 'Option 2', 'Option 3'],
  value: selectedValue,
  hint: 'Select an option',
  onChanged: (value) {
    setState(() => selectedValue = value);
  },
)
```

### Container
```dart
// Basic
MaxUIContainer(
  backgroundColor: Colors.white,
  showShadow: true,
  child: Text('Hello'),
)

// Card
MaxUICard(
  elevation: 2,
  onTap: () => print('Tapped'),
  child: Text('Card content'),
)

// Gradient
MaxUIGradientContainer(
  gradient: LinearGradient(
    colors: [Colors.blue, Colors.purple],
  ),
  child: Text('Gradient'),
)
```

### Bottom Sheet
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
    ],
  ),
);
```

### Image Picker
```dart
MaxUIImagePickerSheet.show(
  context: context,
  onSourceSelected: (source) {
    if (source == ImagePickerSource.camera) {
      // Handle camera
    } else {
      // Handle gallery
    }
  },
);
```

---

## 🎨 Theme Integration

All components respect your app's theme:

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

Properties respected:
- `primaryColor` - For accents
- `scaffoldBackgroundColor` - For backgrounds
- `textTheme` - For text styling
- `colorScheme` - For Material 3 colors

---

## 📝 Common Patterns

### Pattern 1: List with Cards
```dart
ListView(
  children: items.map((item) {
    return MaxUICard(
      child: ListTile(
        title: Text(item.title),
        onTap: () => handleTap(item),
      ),
    );
  }).toList(),
)
```

### Pattern 2: Form with Dropdowns
```dart
Column(
  children: [
    MaxUIDropdown<String>(
      items: countries,
      hint: 'Select Country',
      onChanged: (value) => setState(() => country = value),
    ),
    SizedBox(height: 16),
    MaxUIDropdown<String>(
      items: cities,
      hint: 'Select City',
      onChanged: (value) => setState(() => city = value),
    ),
  ],
)
```

### Pattern 3: Action with Feedback
```dart
ElevatedButton(
  onPressed: () {
    try {
      performAction();
      MaxUISnackbar.success(
        context: context,
        message: 'Action successful!',
      );
    } catch (e) {
      MaxUISnackbar.error(
        context: context,
        message: 'Error: ${e.toString()}',
      );
    }
  },
  child: Text('Perform Action'),
)
```

### Pattern 4: Custom Menu
```dart
void showMenu() {
  MaxUIBottomSheet.show(
    context: context,
    title: 'Menu',
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildMenuItem('Edit', Icons.edit, () => handleEdit()),
        _buildMenuItem('Delete', Icons.delete, () => handleDelete()),
        _buildMenuItem('Share', Icons.share, () => handleShare()),
      ],
    ),
  );
}

Widget _buildMenuItem(String label, IconData icon, VoidCallback onTap) {
  return ListTile(
    leading: Icon(icon),
    title: Text(label),
    onTap: () {
      Navigator.pop(context);
      onTap();
    },
  );
}
```

---

## 🧪 Running Tests

```bash
# Run all tests
flutter test

# Run specific test
flutter test test/components/app_bar_test.dart

# Run with coverage
flutter test --coverage
```

---

## 📚 Detailed Documentation

For more information, see:

1. **README.md** - Full reference documentation
2. **lib/src/ARCHITECTURE.dart** - Technical architecture
3. **lib/src/component_index.dart** - Component quick reference
4. **lib/main.dart** - Working example app
5. **DELIVERABLES.md** - Project completion summary

---

## ❓ FAQ

### Q: Can I customize component colors?
**A:** Yes! All components accept color parameters. They default to theme colors if not specified.

### Q: How do I use with custom Dropdowns?
**A:** Use the `itemBuilder` and `selectedItemBuilder` parameters:
```dart
MaxUIDropdown<User>(
  items: users,
  itemBuilder: (context, user) => MaxUIDropdownItem(
    label: user.name,
    leadingIcon: Icons.person,
  ),
  onChanged: (user) { /* ... */ },
)
```

### Q: Can I change component spacing?
**A:** Yes! Use `padding`, `margin`, and other layout parameters.

### Q: Are components responsive?
**A:** Components use flexible layouts. They work on all screen sizes.

### Q: Can I test my app with these components?
**A:** Yes! Components are built with standard Flutter widgets, fully testable.

### Q: How do I add more components?
**A:** Follow the structure in `lib/src/components/` and the architecture guide.

---

## 🐛 Troubleshooting

### Components not showing?
1. Verify import: `import 'package:max_ui_v1/max_ui_v1.dart';`
2. Ensure it's wrapped in MaterialApp
3. Check BuildContext is available

### Theme colors not applied?
1. Verify MaterialApp has a theme
2. Check component doesn't have hardcoded colors
3. Use `Theme.of(context)` for theme colors

### Tests failing?
1. Run `flutter pub get`
2. Run `flutter analyze`
3. Check test output for specific errors

---

## 📞 Getting Help

1. Check the example app (`lib/main.dart`)
2. Read component documentation comments
3. Review usage examples in README.md
4. Look at test cases for behavior reference
5. Check ARCHITECTURE.md for design patterns

---

## ✅ Checklist for Using in Your App

- [ ] Run `flutter pub get`
- [ ] Verify package imports correctly
- [ ] Test example app runs
- [ ] Review component styles
- [ ] Customize colors/sizes if needed
- [ ] Integrate into your app
- [ ] Test on target devices
- [ ] Review accessibility features
- [ ] Run final tests

---

## 🎓 Learning Path

1. **Start Here**: Run the example app to see all components
2. **Understand**: Read README.md for each component
3. **Reference**: Use component quick reference for syntax
4. **Customize**: Modify parameters to match your design
5. **Extend**: Build on components for your specific needs
6. **Test**: Write tests for your custom implementations

---

## 🚀 You're Ready!

You have a complete, production-ready UI component library. Start building amazing Flutter apps! 🎉

For questions or issues:
1. Check the documentation
2. Review the example app
3. Look at the tests
4. Check component comments

Happy coding! 💻
