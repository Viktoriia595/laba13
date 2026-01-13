import 'package:flutter/material.dart';
import 'widgets/notes_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFDF4FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFD7B4F3),
          centerTitle: true,
        ),
      ),
      home: const NotesPage(),
    );
  }
}
