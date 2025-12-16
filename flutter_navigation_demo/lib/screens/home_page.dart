import 'package:flutter/material.dart';
import 'detail_screen.dart';
import 'data_entry_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _receivedData = "Aplikasi berhasil dibuat.";

  // Konten untuk BottomNavigationBar
  late final List<Widget> _widgetOptions = <Widget>[
    _buildHomeScreen(), // Halaman Home/Index 0
    const Text('Pengaturan', style: TextStyle(fontSize: 30, color: Colors.black)), // Halaman Pengaturan/Index 1
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Widget konten untuk Home
  Widget _buildHomeScreen() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const Text(
            'Selamat Datang',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          const SizedBox(height: 20),
          // Bagian untuk menampilkan data yang diterima
          Card(
            color: Theme.of(context).colorScheme.surface,
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                'Data Diterima: $_receivedData',
                style: const TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
          ),
          const SizedBox(height: 30),
          // Tombol untuk navigasi ke DetailScreen
          ElevatedButton.icon(
            onPressed: () {
              // Navigasi dengan Navigator.push()
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetailScreen(data: 'Data Awal dari Home'),
                ),
              );
            },
            icon: const Icon(Icons.info_outline),
            label: const Text('Ke Halaman Detail'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
          const SizedBox(height: 10),
          // Tombol untuk navigasi ke DataEntryScreen dan menerima data
          ElevatedButton.icon(
            onPressed: () async {
              // Navigasi dan menunggu hasil (mengirim data balik)
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DataEntryScreen()),
              );

              // Cek jika data diterima, lalu perbarui state
              if (result != null && result is String) {
                setState(() {
                  _receivedData = result;
                });
              }
            },
            icon: const Icon(Icons.send),
            label: const Text('Kirim Data Balik'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              backgroundColor: Theme.of(context).colorScheme.secondary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DashBoard'),
        backgroundColor: Theme.of(context).colorScheme.primary, // Soft Orange
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      // 📝 Konten Body
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      // ⚓ Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Pengaturan',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary, // Soft Orange
        unselectedItemColor: Colors.grey[600],
        onTap: _onItemTapped,
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
    );
  }
}