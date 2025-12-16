import 'package:flutter/material.dart';
import 'package:student_activity_tracker/model/activity_model.dart';

// Ganti package name sesuai dengan nama folder proyek Anda
// import 'package:nama_proyek_anda/model/activity_model.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  // GlobalKey tidak diperlukan karena validasi dilakukan manual
  // final _formKey = GlobalKey<FormState>();

  String _activityName = '';
  String _category = 'Belajar';
  double _duration = 1.0;
  bool _isCompleted = false;
  String _notes = '';

  final List<String> _categories = [
    'Belajar',
    'Ibadah',
    'Olahraga',
    'Hiburan',
    'Lainnya',
  ];

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Input Error', style: TextStyle(color: Colors.red)),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _saveActivity() {
    // Validasi: Nama Aktivitas wajib diisi
    if (_activityName.trim().isEmpty) {
      _showErrorDialog('Nama Aktivitas wajib diisi!');
      return;
    }

    final newActivity = Activity(
      name: _activityName.trim(),
      category: _category,
      duration: _duration,
      isCompleted: _isCompleted,
      notes: _notes.trim(),
    );

    // Kirim data kembali ke HomePage
    Navigator.pop(context, newActivity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catat Aktivitas Baru'),
        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.9),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 1. Nama Aktivitas (TextField)
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Nama Aktivitas',
                hintText: 'Contoh: Belajar Algoritma',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.label),
              ),
              onChanged: (value) => _activityName = value,
            ),
            const SizedBox(height: 20),

            // 2. Kategori Aktivitas (DropdownButtonFormField)
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Kategori Aktivitas',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              value: _category,
              items: _categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() => _category = newValue);
                }
              },
            ),
            const SizedBox(height: 20),

            // 3. Status Aktivitas (SwitchListTile)
            Card(
              elevation: 0,
              color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
              child: SwitchListTile(
                title: const Text('Status Aktivitas', style: TextStyle(fontWeight: FontWeight.w500)),
                subtitle: Text(_isCompleted ? 'Sudah Selesai' : 'Belum Selesai'),
                value: _isCompleted,
                onChanged: (bool value) {
                  setState(() => _isCompleted = value);
                },
                secondary: Icon(_isCompleted ? Icons.check_circle_outline : Icons.pending_actions),
                // Gunakan switch Material 3 yang modern
                activeColor: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 20),

            // 4. Durasi (Slider)
            Text(
              'Durasi: ${_duration.toStringAsFixed(1)} Jam',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Slider(
              value: _duration,
              min: 1.0,
              max: 8.0,
              divisions: 14,
              label: _duration.toStringAsFixed(1),
              onChanged: (double value) {
                setState(() => _duration = value);
              },
            ),
            const SizedBox(height: 10),

            // 5. Catatan Tambahan (TextField multiline)
            TextFormField(
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Catatan Tambahan (Opsional)',
                hintText: 'Detail tugas, kesulitan, atau hasil.',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.notes),
              ),
              onChanged: (value) => _notes = value,
            ),
            const SizedBox(height: 40),

            // 6. Tombol Simpan (ElevatedButton)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _saveActivity,
                icon: const Icon(Icons.check_circle),
                label: const Text('Simpan Aktivitas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  // Warna konsisten dengan tema
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}