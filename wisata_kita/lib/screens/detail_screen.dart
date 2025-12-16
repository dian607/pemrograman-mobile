import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/destination_model.dart';
import '../providers/destination_provider.dart';
import 'form_screen.dart';

class DetailScreen extends StatefulWidget {
  final Destination destination;

  const DetailScreen({super.key, required this.destination});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // State untuk Tab (0: Deskripsi, 1: Biaya, 2: Ulasan)
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Ambil warna tema
    final bgColor = Theme.of(context).cardColor;
    final txtColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

    return Scaffold(
      body: Stack(
        children: [
          // 1. GAMBAR (Fixed Background)
          Positioned(
            top: 0, left: 0, right: 0,
            height: MediaQuery.of(context).size.height * 0.5,
            child: Image.network(
              widget.destination.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_,__,___) => Container(color: Colors.grey),
            ),
          ),

          // 2. HEADER BUTTONS (Back & Edit)
          Positioned(
            top: 50, left: 20, right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildIconBtn(Icons.arrow_back, onTap: () => Navigator.pop(context)),
                Row(
                  children: [
                     _buildIconBtn(Icons.edit, onTap: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => FormScreen(destination: widget.destination)));
                     }),
                     const SizedBox(width: 10),
                     _buildIconBtn(Icons.delete, color: Colors.red, onTap: () => _confirmDelete(context)),
                  ],
                )
              ],
            ),
          ),

          // 3. SHEET KONTEN (Putih/Gelap Melengkung)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              // FIX OVERFLOW: Jangan set tinggi fix, pakai constraints atau biarkan fleksibel di dalam Expanded column parent jika ada
              // Disini kita pakai height fix 60% layar tapi konten didalamnya scrollable
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 30, 24, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle Bar
                    Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
                    const SizedBox(height: 20),

                    // Judul & Lokasi
                    Text(widget.destination.name, style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.bold, color: txtColor)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Color(0xFF4B7B9A), size: 18),
                        const SizedBox(width: 4),
                        Text(widget.destination.location, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14)),
                      ],
                    ),

                    const SizedBox(height: 25),
                    
                    // TABS BUTTONS (Interactive)
                    Row(
                      children: [
                        _buildTabItem("Deskripsi", 0, txtColor),
                        const SizedBox(width: 20),
                        _buildTabItem("Biaya", 1, txtColor),
                        const SizedBox(width: 20),
                        _buildTabItem("Ulasan", 2, txtColor),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // KONTEN BERUBAH SESUAI TAB (FIX OVERFLOW PAKE EXPANDED)
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: _buildTabContent(txtColor),
                      ),
                    ),

                    // BOTTOM BAR (Harga & Booking)
                    Divider(color: Colors.grey[300]),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Rp ${widget.destination.price.toStringAsFixed(0)}", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF4B7B9A))),
                              Text("/hari", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4B7B9A),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 0,
                            ),
                            child: Text("Booking Sekarang", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  // Widget Tab Item yang bisa diklik
  Widget _buildTabItem(String title, int index, Color txtColor) {
    bool isActive = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title, 
            style: GoogleFonts.poppins(
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal, 
              color: isActive ? const Color(0xFF4B7B9A) : Colors.grey, 
              fontSize: 16
            )
          ),
          if (isActive)
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: 20, height: 3, 
              decoration: BoxDecoration(color: const Color(0xFF4B7B9A), borderRadius: BorderRadius.circular(2))
            )
        ],
      ),
    );
  }

  // Konten dinamis berdasarkan Tab
  Widget _buildTabContent(Color txtColor) {
    switch (_selectedIndex) {
      case 0: // Deskripsi
        return Text(
          widget.destination.description,
          style: GoogleFonts.poppins(color: Colors.grey[600], height: 1.6),
        );
      case 1: // Biaya (Dummy Breakdown)
        return Column(
          children: [
            _buildCostRow("Tiket Masuk", "Rp 50.000", txtColor),
            _buildCostRow("Pemandu Wisata", "Rp 100.000", txtColor),
            _buildCostRow("Sewa Kendaraan", "Rp ${widget.destination.price.toStringAsFixed(0)}", txtColor),
            const Divider(),
            _buildCostRow("Total Estimasi", "Rp ${(widget.destination.price + 150000).toStringAsFixed(0)}", const Color(0xFF4B7B9A), isBold: true),
          ],
        );
      case 2: // Ulasan (Dummy Reviews)
        return Column(
          children: [
            _buildReviewItem("Dian Agus Saputra", "Tempatnya sangat indah, worth it banget!", 5, txtColor),
            _buildReviewItem("Siti Aminah", "Akses jalan lumayan susah, tapi pemandangannya juara.", 4, txtColor),
            _buildReviewItem("M. Iqbal", "Best experience ever in Indonesia.", 5, txtColor),
          ],
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildCostRow(String label, String value, Color color, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(color: Colors.grey)),
          Text(value, style: GoogleFonts.poppins(color: color, fontWeight: isBold ? FontWeight.bold : FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildReviewItem(String name, String comment, int stars, Color txtColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: txtColor)),
              Row(children: List.generate(stars, (index) => const Icon(Icons.star, size: 14, color: Colors.amber))),
            ],
          ),
          const SizedBox(height: 4),
          Text(comment, style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildIconBtn(IconData icon, {Color color = Colors.black87, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
          color: Colors.white, // Tombol selalu putih biar kontras sama gambar
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
      final confirm = await showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Hapus Data'),
          content: const Text('Yakin ingin menghapus wisata ini?'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
            TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Hapus', style: TextStyle(color: Colors.red))),
          ],
        )
      );

      if (confirm == true) {
        if (!mounted) return;
        await Provider.of<DestinationProvider>(context, listen: false).deleteDestination(widget.destination.id!);
        if (!mounted) return;
        Navigator.pop(context);
      }
  }
}