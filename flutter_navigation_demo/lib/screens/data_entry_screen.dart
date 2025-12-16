import 'package:flutter/material.dart';

class DataEntryScreen extends StatefulWidget {
  const DataEntryScreen({super.key});

  @override
  State<DataEntryScreen> createState() => _DataEntryScreenState();
}

class _DataEntryScreenState extends State<DataEntryScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kirim Data Balik'),
        backgroundColor: Theme.of(context).colorScheme.secondary, // Warna Orange Cerah
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Masukkan Data : ',
              style: TextStyle(fontSize: 16, color: Colors.black),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Mahasiswa a.n Dian Agus Saputra telah berhasil membuat App Demo Navigasi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            // Tombol untuk mengirim data dan kembali
            ElevatedButton.icon(
              onPressed: () {
                // 📤 Mengirim data kembali dengan Navigator.pop(context, result)
                String dataToReturn = _controller.text.isEmpty
                    ? "Tidak ada data dimasukkan."
                    : _controller.text;
                Navigator.pop(context, dataToReturn);
              },
              icon: const Icon(Icons.check),
              label: const Text('Kirim Data & Kembali'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.secondary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}