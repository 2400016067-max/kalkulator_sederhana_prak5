import 'package:flutter/material.dart';
// Mengimpor halaman yang akan kita buat selanjutnya
import '../screens/profile/profile_screen.dart';
import '../screens/calculator/calculator_screen.dart';

class MainNav extends StatefulWidget {
  const MainNav({super.key});

  @override
  State<MainNav> createState() => _MainNavState();
}

class _MainNavState extends State<MainNav> {
  // Indeks untuk melacak halaman mana yang sedang aktif
  int _currentIndex = 0;

  // Daftar halaman yang akan ditampilkan dalam navigasi 
  final List<Widget> _pages = [
    const ProfileScreen(),
    const CalculatorScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menampilkan halaman sesuai dengan indeks yang dipilih
      body: _pages[_currentIndex],
      
      // Implementasi BottomNavigationBar sesuai instruksi praktikum 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          // Memberitahu Flutter untuk membangun ulang UI karena indeks berubah 
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            activeIcon: Icon(Icons.calculate),
            label: 'Kalkulator',
          ),
        ],
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}