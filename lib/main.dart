import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/samsung_detail_screen.dart';
import 'screens/brand_screen.dart';

void main() {
  runApp(const TodoCelularApp());
}

class TodoCelularApp extends StatelessWidget {
  const TodoCelularApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TodoCelular',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0284c7)),
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/samsung': (context) => const SamsungDetailScreen(),
        '/iphone': (context) => const BrandScreen(brand: 'IPHONE'),
        '/xiaomi': (context) => const BrandScreen(brand: 'XIAOMI'),
      },
    );
  }
}