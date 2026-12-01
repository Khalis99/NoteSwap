import 'package:flutter/material.dart';
import 'package:noteswap/shell_screen.dart';

void main() => runApp(const NoteSwapApp());

class NoteSwapApp extends StatelessWidget {
  const NoteSwapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NoteSwap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const ShellScreen(),
    );
  }
}
