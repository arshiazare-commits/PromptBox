import 'package:flutter/material.dart';
import 'ui/home_screen.dart';

void main() {
  runApp(const PromptBoxApp());
}

class PromptBoxApp extends StatelessWidget {
  const PromptBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PromptBox',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
