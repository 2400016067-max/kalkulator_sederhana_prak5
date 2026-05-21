import 'package:flutter/material.dart';

class CalcDisplay extends StatelessWidget {
  final String expression; // Menampilkan proses 
  final String result;     // Menampilkan hasil akhir 

  const CalcDisplay({
    super.key, 
    required this.expression, 
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: BoxDecoration(
        // Desain Neumorphic/Glassmorphism sederhana
        color: Colors.blueAccent.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.1), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end, // Alur teks dari kanan (standar kalkulator)
        children: [
          // Baris 1: Ekspresi / Riwayat Input
          Text(
            expression.isEmpty ? "" : expression,
            style: TextStyle(
              fontSize: 18,
              color: Colors.blueGrey.withOpacity(0.7),
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          
          // Baris 2: Hasil Utama 
          FittedBox(
            child: Text(
              result,
              style: const TextStyle(
                fontSize: 56, // Ukuran lebih besar agar dominan
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
                height: 1.0, // Menghilangkan padding vertikal bawaan teks
              ),
            ),
          ),
        ],
      ),
    );
  }
}