import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; 
// Menghubungkan ke kerangka navigasi utama aplikasi
import 'navigation/main_nav.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget { 
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) { 
    return MaterialApp(
      title: 'Kalkulator & Profil Imam',
      debugShowCheckedModeBanner: false,
      
      // Pengaturan Tema Global [cite: 110]
      theme: ThemeData(
        useMaterial3: true, // Menggunakan desain Material 3 yang modern
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        
        // Menerapkan font Poppins ke seluruh teks di aplikasi secara otomatis [cite: 262-270]
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      
      // Halaman awal yang akan merender BottomNavigationBar [cite: 276, 280]
      home: const MainNav(), 
    );
  }
}