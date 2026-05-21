import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Header Section dengan Background Melengkung
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 200,
                  decoration: const BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50),
                      bottomRight: Radius.circular(50),
                    ),
                  ),
                ),
                // Foto Profil dengan Border (Tugas 1: Foto Profil) [cite: 181, 193]
                Positioned(
                  top: 120,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(blurRadius: 10, color: Colors.black12, spreadRadius: 2)
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 70,
                      backgroundColor: Colors.blueAccent,
                      backgroundImage: AssetImage('assets/images/profile.jpg'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 80),

            // 2. Nama & Identitas (Tugas 1: Nama Lengkap) [cite: 182]
            const Text(
              'Imam Faqih Masduqi',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'NIM: 2400016067',
              style: TextStyle(
                fontSize: 16,
                color: Colors.blueAccent,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30),

            // 3. Detail Informasi (Tugas 1: Jurusan & Deskripsi) [cite: 183, 184]
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Column(
                  children: [
                    _buildInfoRow(Icons.school_rounded, "Program Studi", "Sistem Informasi"),
                    const Divider(height: 30, thickness: 0.5),
                    _buildInfoRow(Icons.apartment_rounded, "Instansi", "Universitas Ahmad Dahlan"),
                    const Divider(height: 30, thickness: 0.5),
                    _buildInfoRow(Icons.verified_user_rounded, "Status", "Flutter Developer Beginner"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // 4. Social Media / Action Buttons (Estetika Tambahan)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialBtn(Icons.alternate_email_rounded),
                _buildSocialBtn(Icons.code_rounded),
                _buildSocialBtn(Icons.share_rounded),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Widget Helper: Baris Informasi agar kode tetap rapi (DRY Principle)
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blueAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.blueAccent, size: 24),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  // Widget Helper: Tombol Sosial
  Widget _buildSocialBtn(IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: IconButton.filledTonal(
        onPressed: () {},
        icon: Icon(icon),
        style: IconButton.styleFrom(
          backgroundColor: Colors.blueAccent.withOpacity(0.05),
          foregroundColor: Colors.blueAccent,
        ),
      ),
    );
  }
}