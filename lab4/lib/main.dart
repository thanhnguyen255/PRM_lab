import 'package:flutter/material.dart';
import 'core_widgets_demo.dart';
import 'input_controls_demo.dart';
import 'layout_demo.dart';
import 'scaffold_theme_demo.dart';
import 'debug_fix_demo.dart';

void main() {
  runApp(const Lab4App());
}

class Lab4App extends StatelessWidget {
  const Lab4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 4 Flutter UI',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 4 – Flutter UI Fundamentals')),
      body: ListView(
        children: [
          buildItem(context, 'Exercise 1 - Core Widgets', const CoreWidgetsDemo()),
          buildItem(context, 'Exercise 2 - Input Widgets', const InputControlsDemo()),
          buildItem(context, 'Exercise 3 - Layout Basics', const LayoutDemo()),
          buildItem(context, 'Exercise 4 - Scaffold & Theme', const ScaffoldThemeDemo()),
          buildItem(context, 'Exercise 5 - Debug & Fix UI Errors', const DebugFixDemo()),
        ],
      ),
    );
  }

  Widget buildItem(BuildContext context, String title, Widget screen) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      ),
    );
  }
}