// lib/models/dosen.dart

class Dosen {
  final String nama;
  final String nidn;
  final String prodi;
  final String keahlian;
  final String fotoUrl;

  const Dosen({
    required this.nama,
    required this.nidn,
    required this.prodi,
    required this.keahlian,
    required this.fotoUrl,
  });
}

// Data Dummy
const List<Dosen> daftarDosen = [
  Dosen(
    nama: 'Fatima Felawati, S.Kom, M.Kom',
    nidn: '199305112025052004',
    prodi: 'Sistem Informasi',
    keahlian: 'Sistem Informasi Manajemen',
    fotoUrl: 'assets/images/pctr.jpg',
  ),
  Dosen(
    nama: 'M.Yusuf, S.Kom,. M.S.I.',
    nidn: '1988021420191007',
    prodi: 'Sistem Informasi',
    keahlian: 'Database Sistem, ERD',
    fotoUrl: 'https://i.pravatar.cc/150?img=2',
  ),
  Dosen(
    nama: 'Wahyu Anggoro, M.Kom',
    nidn: '1571082309960021',
    prodi: 'Sistem Informasi',
    keahlian: 'Jaringan Komputer, Keamanan Siber',
    fotoUrl: 'https://i.pravatar.cc/150?img=3',
  ),
];
