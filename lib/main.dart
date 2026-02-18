import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const ElimuNotesApp());
}

class ElimuNotesApp extends StatelessWidget {
  const ElimuNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Elimu Notes',
      theme: ThemeData(
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto', 
      ),
      home: const SplashScreen(),
    );
  }
}