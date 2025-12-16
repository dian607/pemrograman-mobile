// lib/screens/dosen_list_screen.dart

import 'package:flutter/material.dart';
import '../models/dosen.dart';
import 'dosen_detail_screen.dart';

class DosenListScreen extends StatelessWidget {
  const DosenListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Profil Dosen'),
        backgroundColor: Colors.indigo,
      ),
      // Menggunakan ListView untuk daftar elemen yang bisa di-scroll
      body: ListView.builder(
        itemCount: daftarDosen.length,
        itemBuilder: (context, index) {
          final dosen = daftarDosen[index];
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 5.0,
            ),
            // Menggunakan Card untuk tampilan menarik
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                // Menggunakan CircleAvatar sebagai foto profil
                leading: CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(dosen.fotoUrl),
                  backgroundColor: Colors.indigo.shade100,
                ),
                title: Text(
                  dosen.nama,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(dosen.prodi, style: TextStyle(color: Colors.blueGrey)),
                    Text('NIDN: ${dosen.nidn}'),
                  ],
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.indigo,
                ),

                // Navigasi ke halaman detail saat item di-tap
                onTap: () {
                  // Menggunakan Navigator.push() untuk pindah halaman (menambahkan ke stack)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      // Meneruskan objek Dosen ke halaman detail
                      builder: (context) => DosenDetailScreen(dosen: dosen),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
