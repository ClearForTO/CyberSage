import 'package:flutter/material.dart';
import 'screens/loading_screen.dart';

void main() {
  runApp(const CyberSageApp());
}

class CyberSageApp extends StatelessWidget {
  const CyberSageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberSage',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF00FFFF),
          secondary: const Color(0xFF8B5CF6),
          surface: Colors.transparent,
        ),
      ),
      home: const LoadingScreen(),
    );
  }
}