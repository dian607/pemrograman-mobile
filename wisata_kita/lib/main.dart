import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'providers/destination_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DestinationProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    // Warna Utama
    const primaryColor = Color(0xFF4B7B9A); 
    
    // Warna Teks
    final textTheme = GoogleFonts.poppinsTextTheme().apply(
      bodyColor: themeProvider.isDarkMode ? Colors.white : const Color(0xFF2D3142),
      displayColor: themeProvider.isDarkMode ? Colors.white : const Color(0xFF2D3142),
    );

    return MaterialApp(
      title: 'WisataKita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: primaryColor,
        // LOGIC WARNA BACKGROUND
        scaffoldBackgroundColor: themeProvider.isDarkMode ? const Color(0xFF121212) : const Color(0xFFF9F9F9),
        cardColor: themeProvider.isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        
        textTheme: textTheme,
        
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          brightness: themeProvider.isDarkMode ? Brightness.dark : Brightness.light,
          primary: primaryColor,
        ),
        
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: themeProvider.isDarkMode ? Colors.white : Colors.black87),
          titleTextStyle: GoogleFonts.poppins(
            color: themeProvider.isDarkMode ? Colors.white : Colors.black87, 
            fontSize: 18, 
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}