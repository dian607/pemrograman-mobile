// main.dart
import 'package:flutter/material.dart';
import 'feedback_model.dart';

void main() {
  runApp(const FormFeedbackApp());
}

class FormFeedbackApp extends StatelessWidget {
  const FormFeedbackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Feedback App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Definisikan rute (routes) untuk navigasi
      initialRoute: '/',
      routes: {
        '/': (context) => const FeedbackFormScreen(),
        '/result': (context) => const FeedbackResultScreen(),
      },
    );
  }
}

// =======================================================
// HALAMAN 1: Formulir Feedback (Menggunakan StatefulWidget)
// =======================================================

class FeedbackFormScreen extends StatefulWidget {
  const FeedbackFormScreen({super.key});

  @override
  State<FeedbackFormScreen> createState() => _FeedbackFormScreenState();
}

class _FeedbackFormScreenState extends State<FeedbackFormScreen> {
  // GlobalKey untuk validasi form
  final _formKey = GlobalKey<FormState>();

  // Controllers untuk mengambil input dari TextField
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();

  // State untuk rating, diinisialisasi ke 5 (nilai default)
  int _currentRating = 5;

  @override
  void dispose() {
    // Pastikan controller di-dispose untuk menghindari kebocoran memori
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  // Fungsi untuk memproses pengiriman form
  void _submitForm() {
    // Validasi form
    if (_formKey.currentState!.validate()) {
      // Data FeedbackModel dibuat dari input user
      final feedback = FeedbackModel(
        name: _nameController.text,
        comment: _commentController.text,
        rating: _currentRating,
      );

      // Navigasi ke Halaman 2 dan mengirim objek feedback
      Navigator.pushNamed(
        context,
        '/result',
        arguments: feedback,
      );
    }
  }

  // Fungsi untuk memperbarui state rating secara real-time
  void _setRating(int? newRating) {
    if (newRating != null) {
      // Menggunakan setState() untuk memperbarui data
      setState(() {
        _currentRating = newRating;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📝 Formulir Feedback'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Input Nama
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Anda',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Input Komentar
              TextFormField(
                controller: _commentController,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Komentar/Saran',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.comment),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Komentar tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Input Rating (menggunakan DropdownButton)
              const Text(
                'Rating (1-5):',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Widget untuk memilih Rating (Menggunakan setState di _setRating)
              DropdownButtonFormField<int>(
                initialValue: _currentRating,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.star),
                ),
                items: List.generate(5, (index) {
                  final ratingValue = index + 1;
                  return DropdownMenuItem<int>(
                    value: ratingValue,
                    child: Text('$ratingValue Bintang'),
                  );
                }),
                onChanged: _setRating, // Memanggil setState di fungsi _setRating
                validator: (value) {
                  if (value == null) {
                    return 'Pilih rating';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // Tombol Kirim
              Center(
                child: ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.send),
                  label: const Text('Kirim Feedback', style: TextStyle(fontSize: 18)),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =======================================================
// HALAMAN 2: Menampilkan Hasil Feedback
// =======================================================

class FeedbackResultScreen extends StatelessWidget {
  const FeedbackResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Menerima data FeedbackModel yang dikirim melalui Navigator
    final feedback = ModalRoute.of(context)!.settings.arguments as FeedbackModel;

    return Scaffold(
      appBar: AppBar(
        title: const Text('✅ Hasil Feedback'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Terima kasih atas feedback Anda!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                textAlign: TextAlign.center,
              ),
              const Divider(height: 40),

              // Tampilkan hasil
              _buildResultRow('Nama', feedback.name, Icons.person),
              _buildResultRow('Rating', '${feedback.rating}/5', Icons.star),
              _buildResultRow('Komentar', feedback.comment, Icons.comment),

              const SizedBox(height: 40),

              // Tombol kembali
              Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Navigator.pop() untuk kembali ke halaman sebelumnya
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Formulir'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey, // Warna abu-abu untuk tombol kembali
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widget untuk menampilkan baris hasil
  Widget _buildResultRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blueGrey, size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$label:',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}