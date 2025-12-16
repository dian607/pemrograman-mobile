// lib/screens/dosen_detail_screen.dart

import 'package:flutter/material.dart';
import '../models/dosen.dart';

class DosenDetailScreen extends StatelessWidget {
  final Dosen dosen;

  const DosenDetailScreen({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Profil Dosen'),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Bagian Foto dan Nama (Menggunakan Column untuk tata letak vertikal)
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(dosen.fotoUrl),
                    backgroundColor: Colors.indigo.shade200,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    dosen.nama,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    dosen.prodi,
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Bagian Detail Informasi (Card yang responsif dan rapi)
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('NIDN', dosen.nidn, Icons.badge_outlined),
                    _buildDetailRow(
                      'Program Studi',
                      dosen.prodi,
                      Icons.school_outlined,
                    ),
                    _buildDetailRow(
                      'Keahlian',
                      dosen.keahlian,
                      Icons.lightbulb_outline,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Tombol Kembali
            ElevatedButton.icon(
              onPressed: () {
                // Menggunakan Navigator.pop() untuk kembali ke halaman sebelumnya (menghapus dari stack)
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Daftar Dosen'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pembantu untuk baris detail (Menggunakan Row untuk tata letak horizontal)
  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.indigo, size: 20),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(': $value', style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
