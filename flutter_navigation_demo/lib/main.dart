import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 🍊 Menggunakan Material 3 dan skema warna soft orange/cream
    return MaterialApp(
      title: 'Flutter Navigation Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Tambahkan ini untuk memastikan semua Scaffold menggunakan warna Cream
        scaffoldBackgroundColor: const Color(0xFFFFFDD0),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.deepOrange,
          // Hapus background: Color(0xFFFFFDD0) di sini, sudah dicover oleh scaffoldBackgroundColor
        ).copyWith(
          primary: const Color(0xFFFFB74D),
          secondary: const Color(0xFFFFA726),
          surface: Colors.white,
        ),
      ),
      home: const HomePage(), // Halaman utama dengan BottomNavigationBar
    );
  }
}