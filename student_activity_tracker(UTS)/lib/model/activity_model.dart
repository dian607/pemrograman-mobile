class Activity {
  String name;
  String category;
  double duration; // Durasi dalam jam
  bool isCompleted;
  String notes;

  Activity({
    required this.name,
    required this.category,
    required this.duration,
    this.isCompleted = false,
    this.notes = '',
  });

  // Getter yang digunakan di seluruh aplikasi untuk menampilkan status
  String get statusText => isCompleted ? 'Sudah Selesai' : 'Belum Selesai';
}