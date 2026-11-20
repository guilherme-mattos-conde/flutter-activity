import 'package:flutter/material.dart';
import 'screens/principal_screen.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Saborê',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8F6F0),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF245745),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F6F0),
          foregroundColor: Color(0xFF245745),
        ),
      ),
      home: const PrincipalScreen(),
    );
  }
}
