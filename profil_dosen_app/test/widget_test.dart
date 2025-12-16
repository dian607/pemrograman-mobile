// widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Pastikan import ini sesuai dengan nama file utama Anda
import 'package:profil_dosen_app/main.dart';
import 'package:profil_dosen_app/models/dosen.dart';

void main() {
  // Test utama untuk memverifikasi tampilan Halaman Daftar Dosen
  testWidgets('Aplikasi dapat menampilkan daftar dosen dan navigasi', (
    WidgetTester tester,
  ) async {
    // 1. Build aplikasi dengan nama widget yang benar (ProfilDosenApp)
    await tester.pumpWidget(const ProfilDosenApp());

    // Tunggu satu frame untuk memastikan widget sudah dimuat
    await tester.pumpAndSettle();

    // 2. Verifikasi Halaman 1 (DosenListScreen)

    // Verifikasi judul halaman utama sudah benar
    expect(find.text('Daftar Profil Dosen'), findsOneWidget);

    // Verifikasi Card pertama ada, misalnya mencari nama dosen pertama
    expect(find.text(daftarDosen[0].nama), findsOneWidget);

    // Verifikasi ada ListView di layar (dengan mencari salah satu komponennya, misalnya Card)
    expect(find.byType(Card), findsAtLeastNWidgets(daftarDosen.length));

    // 3. Test Navigasi ke Halaman Detail

    // Tap ListTile (item) pertama di ListView (misalnya Dosen pertama: Dr. Budi Santoso)
    await tester.tap(find.text(daftarDosen[0].nama));

    // Tunggu satu frame agar navigasi selesai
    await tester.pumpAndSettle();

    // 4. Verifikasi Halaman 2 (DosenDetailScreen)

    // Verifikasi judul halaman detail sudah benar
    expect(find.text('Detail Profil Dosen'), findsOneWidget);

    // Verifikasi nama dosen muncul di halaman detail
    expect(find.text(daftarDosen[0].nama), findsOneWidget);

    // Verifikasi NIDN muncul (pastikan detailnya ada)
    expect(find.text(': ${daftarDosen[0].nidn}'), findsOneWidget);

    // 5. Test Tombol Kembali

    // Tap tombol "Kembali ke Daftar Dosen"
    await tester.tap(find.text('Kembali ke Daftar Dosen'));

    // Tunggu satu frame agar Navigator.pop() selesai
    await tester.pumpAndSettle();

    // Verifikasi kembali ke Halaman 1 (judul Halaman Detail sudah hilang, judul Halaman Daftar kembali muncul)
    expect(find.text('Detail Profil Dosen'), findsNothing);
    expect(find.text('Daftar Profil Dosen'), findsOneWidget);
  });
}
