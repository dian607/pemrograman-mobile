import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart'; // Pastikan import ini ada
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    
    // Warna teks mengikuti tema
    final textColor = isDark ? Colors.white : const Color(0xFF2D3142);
    final bgColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Scaffold(
      // Background scaffold otomatis ikut tema main.dart
      appBar: AppBar(
        title: Text("Profile & Settings", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: textColor)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // PROFILE CARD MEWAH
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 8))
                ]
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: const Color(0xFF4B7B9A).withOpacity(0.2),
                    child: const Icon(Icons.person, size: 30, color: Color(0xFF4B7B9A)),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Traveler Guest", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
                      Text("traveler@wisatakita.com", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),
            
            // SETTINGS LIST
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Preferences", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey))
            ),
            const SizedBox(height: 10),
            
            Container(
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  // TOMBOL DARK MODE
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: isDark ? Colors.grey[800] : Colors.grey[100], shape: BoxShape.circle),
                      child: const Icon(Icons.dark_mode_outlined, color: Color(0xFF4B7B9A), size: 20),
                    ),
                    title: Text("Dark Mode", style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: textColor)),
                    trailing: Switch(
                      value: themeProvider.isDarkMode,
                      activeColor: const Color(0xFF4B7B9A),
                      onChanged: (val) {
                        // FIX ERROR MERAH DISINI:
                        // Jangan pakai val, cukup panggil toggleTheme() kosong
                        themeProvider.toggleTheme(); 
                      },
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  ),
                  
                  // Setting Dummy Lainnya
                  const Divider(height: 1),
                  ListTile(
                    leading: Container(
                       padding: const EdgeInsets.all(8),
                       decoration: BoxDecoration(color: isDark ? Colors.grey[800] : Colors.grey[100], shape: BoxShape.circle),
                       child: const Icon(Icons.language, color: Color(0xFF4B7B9A), size: 20),
                    ),
                    title: Text("Language", style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: textColor)),
                    trailing: Text("Indonesia", style: GoogleFonts.poppins(color: Colors.grey)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Tombol Logout Dummy
             SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.red.withOpacity(0.1),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
                  ),
                  child: Text("Log Out", style: GoogleFonts.poppins(color: Colors.red, fontWeight: FontWeight.bold)),
                ),
              )
          ],
        ),
      ),
    );
  }
}