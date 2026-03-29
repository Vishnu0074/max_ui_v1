import 'package:flutter/material.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  runApp(const MyApp());
}

/// Example application demonstrating all Max UI components
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Max UI V1 Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const DemoHomeScreen(),
    );
  }
}

/// Home screen showcasing all components
class DemoHomeScreen extends StatefulWidget {
  const DemoHomeScreen({super.key});

  @override
  State<DemoHomeScreen> createState() => _DemoHomeScreenState();
}

class _DemoHomeScreenState extends State<DemoHomeScreen> {
  String? _selectedOption;
  final List<String> _options = ['Option 1', 'Option 2', 'Option 3', 'Option 4'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MaxUIAppBar(
        title: 'Max UI Components',
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              MaxUISnackbar.info(
                context: context,
                message: 'Max UI V1 - Production Ready UI Library',
              );
            },
          ),
        ],
        titleColor: Colors.white,
        backgroundColor: Theme.of(context).primaryColor,
        showShadow: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // AppBar Demo Section
          _buildSectionTitle(context, 'AppBar Component'),
          const SizedBox(height: 12),
          MaxUIContainer(
            padding: EdgeInsets.zero,
            borderRadius: 0,
            child: MaxUIAppBar(
              title: 'Custom AppBar',
              leading: const Icon(Icons.menu),
              actions: [
                IconButton(icon: const Icon(Icons.search), onPressed: () {})
              ],
              height: 48,
              backgroundColor: Colors.deepOrange,
              titleColor: Colors.white,
            ),
          ),
          const SizedBox(height: 24),

          // Snackbar Demo Section
          _buildSectionTitle(context, 'Snackbar Variants'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildDemoButton(
                context,
                'Success',
                () {
                  MaxUISnackbar.success(
                    context: context,
                    message: 'Action completed successfully!',
                  );
                },
              ),
              _buildDemoButton(
                context,
                'Error',
                () {
                  MaxUISnackbar.error(
                    context: context,
                    message: 'Something went wrong!',
                  );
                },
              ),
              _buildDemoButton(
                context,
                'Warning',
                () {
                  MaxUISnackbar.warning(
                    context: context,
                    message: 'Please be careful!',
                  );
                },
              ),
              _buildDemoButton(
                context,
                'Info',
                () {
                  MaxUISnackbar.info(
                    context: context,
                    message: 'Here is some information.',
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Dropdown Demo Section
          _buildSectionTitle(context, 'Dropdown Component'),
          const SizedBox(height: 12),
          MaxUIDropdown<String>(
            items: _options,
            value: _selectedOption,
            hint: 'Select an option',
            onChanged: (value) {
              setState(() {
                _selectedOption = value;
              });
              MaxUISnackbar.info(
                context: context,
                message: 'Selected: $value',
              );
            },
            showBorder: true,
            borderRadius: 12,
          ),
          const SizedBox(height: 24),

          // Container Demo Section
          _buildSectionTitle(context, 'Container Variants'),
          const SizedBox(height: 12),
          MaxUIContainer(
            backgroundColor: Colors.white,
            borderColor: Theme.of(context).primaryColor,
            showShadow: true,
            borderRadius: 12,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Standard Container',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'This is a reusable container with shadow and border',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          MaxUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Card Component',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'This is a card with elevated styling and ripple effect',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        MaxUISnackbar.info(
                          context: context,
                          message: 'Card tapped!',
                        );
                      },
                      child: const Text('Learn More'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          MaxUIGradientContainer(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).primaryColor,
                Theme.of(context).primaryColor.withOpacity(0.6),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            child: const Center(
              child: Column(
                children: [
                  Text(
                    'Gradient Container',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Beautiful gradient background',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Bottom Sheet Demo Section
          _buildSectionTitle(context, 'Bottom Sheet'),
          const SizedBox(height: 12),
          _buildDemoButton(
            context,
            'Show Bottom Sheet',
            () => _showBottomSheetDemo(),
          ),
          const SizedBox(height: 12),
          _buildDemoButton(
            context,
            'Show Image Picker',
            () => _showImagePickerDemo(),
            variant: 'secondary',
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  /// Build section title widget
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
    );
  }

  /// Build demo button
  Widget _buildDemoButton(
    BuildContext context,
    String label,
    VoidCallback onPressed, {
    String variant = 'primary',
  }) {
    final isPrimary = variant == 'primary';
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            isPrimary ? Theme.of(context).primaryColor : Colors.grey.shade300,
        foregroundColor: isPrimary ? Colors.white : Colors.black,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(label),
    );
  }

  /// Show bottom sheet demo
  void _showBottomSheetDemo() {
    MaxUIBottomSheet.show(
      context: context,
      title: 'Bottom Sheet Demo',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              MaxUISnackbar.info(
                context: context,
                message: 'Settings tapped',
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Help'),
            onTap: () {
              Navigator.pop(context);
              MaxUISnackbar.info(
                context: context,
                message: 'Help tapped',
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              MaxUISnackbar.warning(
                context: context,
                message: 'Logout tapped',
              );
            },
          ),
        ],
      ),
    );
  }

  /// Show image picker demo
  void _showImagePickerDemo() {
    MaxUIImagePickerSheet.show(
      context: context,
      onSourceSelected: (source) {
        final message =
            source == ImagePickerSource.camera ? 'Camera' : 'Gallery';
        MaxUISnackbar.info(
          context: context,
          message: 'Selected: $message',
        );
      },
    );
  }

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
