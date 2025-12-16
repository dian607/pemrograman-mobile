import 'package:flutter/material.dart';
import 'package:student_activity_tracker/model/activity_model.dart';
import 'add_activity_page.dart';
import 'activity_detail_page.dart';

// Ganti package name sesuai dengan nama folder proyek Anda
// import 'package:nama_proyek_anda/model/activity_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Activity> _activities = [
    Activity(name: "Review Materi Flutter", category: "Belajar", duration: 2.5, isCompleted: true),
    Activity(name: "Meditasi Pagi", category: "Ibadah", duration: 0.5),
    Activity(name: "Persiapan Presentasi", category: "Belajar", duration: 3.0),
  ];

  void _navigateToAddActivity() async {
    final newActivity = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddActivityPage()),
    );

    if (newActivity != null && newActivity is Activity) {
      setState(() {
        _activities.add(newActivity);
      });
      _showSnackbar('Aktivitas "${newActivity.name}" berhasil ditambahkan.');
    }
  }

  void _deleteActivity(int index) {
    String activityName = _activities[index].name;
    setState(() {
      _activities.removeAt(index);
    });
    _showSnackbar('Aktivitas "$activityName" berhasil dihapus.');
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.primary,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Activity Tracker'),
      ),
      body: _activities.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment, size: 80, color: Colors.black26),
            SizedBox(height: 10),
            Text('Belum ada aktivitas. Yuk, catat kegiatanmu!',
                style: TextStyle(fontSize: 16, color: Colors.black54)),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _activities.length,
        itemBuilder: (context, index) {
          final activity = _activities[index];

          // Menentukan warna berdasarkan status
          final Color statusColor = activity.isCompleted ? Colors.green.shade700 : Colors.orange.shade700;
          final IconData statusIcon = activity.isCompleted ? Icons.task_alt : Icons.hourglass_empty;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              // Visual status di sebelah kiri
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(statusIcon, color: statusColor),
              ),
              title: Text(
                activity.name,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  decoration: activity.isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(activity.category, style: TextStyle(color: Colors.grey.shade600)),
                  Text('${activity.duration.toStringAsFixed(1)} Jam', style: const TextStyle(fontSize: 12)),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ActivityDetailPage(
                      activity: activity,
                      onDelete: () => _deleteActivity(index),
                    ),
                  ),
                );
                // Update state jika user kembali (meski penghapusan sudah di handle)
                setState(() {});
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToAddActivity,
        label: const Text('Tambah Aktivitas'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}