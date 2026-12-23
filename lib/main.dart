import 'package:flutter/material.dart';

import 'pages/home_page.dart';

// TITIK AWAL APLIKASI
void main() {
  runApp(const MyApp());
}

// PENGATURAN UTAMA APLIKASI
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fajoy',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: const MyHomePage(title: 'Fajoy App'),
    );
  }
}