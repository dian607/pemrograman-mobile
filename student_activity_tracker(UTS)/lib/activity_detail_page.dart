import 'package:flutter/material.dart';
import 'package:student_activity_tracker/model/activity_model.dart';

// Ganti package name sesuai dengan nama folder proyek Anda
// import 'package:nama_proyek_anda/model/activity_model.dart';

class ActivityDetailPage extends StatelessWidget {
  final Activity activity;
  final VoidCallback onDelete;

  const ActivityDetailPage({
    super.key,
    required this.activity,
    required this.onDelete,
  });

  // Widget untuk menampilkan detail dalam format yang rapi
  Widget _buildDetailTile(BuildContext context, String title, String subtitle, IconData icon, Color color) {
    return ListTile(
      leading: Icon(icon, color: color, size: 30),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 16)),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Anda yakin ingin menghapus aktivitas "${activity.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              onDelete();
              Navigator.pop(ctx);
              // Kembali ke HomePage
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = activity.isCompleted ? Colors.green : Colors.red;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Aktivitas'),
        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.9),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Header Aktivitas
            Card(
              margin: EdgeInsets.zero,
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Center(
                  child: Text(
                    activity.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Detail Utama
            Card(
              child: Column(
                children: [
                  _buildDetailTile(
                    context,
                    'Kategori',
                    activity.category,
                    Icons.category,
                    Colors.blue.shade700,
                  ),
                  _buildDetailTile(
                    context,
                    'Durasi',
                    '${activity.duration.toStringAsFixed(1)} Jam',
                    Icons.timer,
                    Colors.orange.shade700,
                  ),
                  _buildDetailTile(
                    context,
                    'Status',
                    activity.statusText,
                    activity.isCompleted ? Icons.check_circle_outline : Icons.pending_actions,
                    statusColor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Catatan Tambahan
            Text(
              'Catatan Tambahan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                activity.notes.isNotEmpty ? activity.notes : 'Tidak ada catatan tambahan.',
                style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              ),
            ),

            const SizedBox(height: 40),

            // Tombol Hapus Aktivitas
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _confirmDelete(context),
                icon: const Icon(Icons.delete_forever),
                label: const Text('Hapus Aktivitas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.red.shade700,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 5,
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Tombol Kembali
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali', style: TextStyle(fontSize: 16)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}