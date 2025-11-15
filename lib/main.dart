import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const NativeFlutterApp());
}

/// The root app demonstrating native-feeling cross-platform UI patterns
///
/// This app showcases professional techniques for making Flutter apps
/// feel completely native on both iOS and Android platforms.
class NativeFlutterApp extends StatelessWidget {
  const NativeFlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Native Flutter Showcase',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}
