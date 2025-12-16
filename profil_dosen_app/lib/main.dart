// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/dosen_list_screen.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        // Tema warna dominan
        primarySwatch: Colors.indigo,
        // Responsivitas adaptif
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Halaman awal aplikasi
      home: const DosenListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
