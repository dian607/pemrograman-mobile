import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/destination_provider.dart';
import '../providers/theme_provider.dart';
import '../models/destination_model.dart';
import 'detail_screen.dart';
import 'form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() => 
      // ignore: use_build_context_synchronously
      Provider.of<DestinationProvider>(context, listen: false).loadDestinations()
    );
  }

  void _showFilterModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor, // Support Dark Mode
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Urutkan Berdasarkan", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _buildFilterOption(ctx, "Default"),
              _buildFilterOption(ctx, "Termurah"),
              _buildFilterOption(ctx, "Termahal"),
              _buildFilterOption(ctx, "Rating Tertinggi"),
            ],
          ),
        );
      }
    );
  }

  Widget _buildFilterOption(BuildContext context, String title) {
    return ListTile(
      title: Text(title, style: GoogleFonts.poppins()),
      onTap: () {
        Provider.of<DestinationProvider>(context, listen: false).setSortOption(title);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final destProvider = Provider.of<DestinationProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context); // Panggil ThemeProvider
    final data = destProvider.getFilteredDestinations(_searchQuery);
    
    // Warna Dinamis
    final isDark = themeProvider.isDarkMode;
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : const Color(0xFF2D3142);

    return Scaffold(
      // Background otomatis ikut theme di main.dart
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HEADER (LOGO DARK MODE)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Wisata Kita',
                        style: GoogleFonts.poppins(
                          fontSize: 24, 
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                      Text(
                        'Ayo temukan destinasi favoritmu',
                        style: GoogleFonts.poppins(
                          fontSize: 14, 
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  // TOMBOL GANTI TEMA
                  Container(
                    decoration: BoxDecoration(
                      color: cardColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        // ignore: deprecated_member_use
                        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))
                      ]
                    ),
                    child: IconButton(
                      // Icon berubah sesuai tema
                      icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode_rounded),
                      color: isDark ? Colors.yellow : const Color(0xFF2D3142),
                      onPressed: () {
                         themeProvider.toggleTheme(); // Fungsi ganti tema
                      },
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 2. SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: cardColor, // Dinamis
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                  ]
                ),
                child: TextField(
                  controller: _searchController,
                  style: TextStyle(color: textColor),
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Cari destinasi...',
                    hintStyle: GoogleFonts.poppins(color: Colors.grey[400]),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.tune, color: Color(0xFF4B7B9A)),
                      onPressed: () => _showFilterModal(context),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 3. KATEGORI TABS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _CategoryTab(text: "Semua", isSelected: destProvider.selectedCategory == 'Semua'),
                    const SizedBox(width: 20),
                    _CategoryTab(text: "Populer", isSelected: destProvider.selectedCategory == 'Populer'),
                    const SizedBox(width: 20),
                    _CategoryTab(text: "Baru", isSelected: destProvider.selectedCategory == 'Baru'),
                    const SizedBox(width: 20),
                    _CategoryTab(text: "Rekomendasi", isSelected: destProvider.selectedCategory == 'Rekomendasi'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 4. LIST WISATA
            Expanded(
              child: destProvider.isLoading 
                ? const Center(child: CircularProgressIndicator())
                : data.isEmpty 
                  ? Center(child: Text("Wisata tidak ditemukan", style: GoogleFonts.poppins(color: textColor)))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return _buildDestinationCard(context, data[index], cardColor, textColor);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF4B7B9A),
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormScreen())),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildDestinationCard(BuildContext context, Destination item, Color bg, Color txt) {
    return GestureDetector(
      onTap: () {
         Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(destination: item)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: bg, // Ikut Tema
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  child: Image.network(
                    item.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, stack) => Container(
                      height: 180, color: Colors.grey[800], 
                      child: const Center(child: Icon(Icons.broken_image, color: Colors.white))
                    ),
                  ),
                ),
                Positioned(
                  top: 12, right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      shape: BoxShape.circle
                    ),
                    child: const Icon(Icons.favorite_border, size: 20, color: Colors.red),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: txt),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          const SizedBox(width: 4),
                          Text(item.rating.toString(), style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: txt)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(item.location, style: GoogleFonts.poppins(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Rp ${item.price.toStringAsFixed(0)} / Hari", 
                    style: GoogleFonts.poppins(color: const Color(0xFF4B7B9A), fontWeight: FontWeight.bold)
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  final String text;
  final bool isSelected;
  const _CategoryTab({required this.text, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Provider.of<DestinationProvider>(context, listen: false).setCategory(text);
      },
      child: Column(
        children: [
          Text(
            text,
            style: GoogleFonts.poppins(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? const Color(0xFF4B7B9A) : Colors.grey,
            ),
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: 4, height: 4,
              decoration: const BoxDecoration(color: Color(0xFF4B7B9A), shape: BoxShape.circle),
            )
        ],
      ),
    );
  }
}