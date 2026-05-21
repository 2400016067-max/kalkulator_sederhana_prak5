import 'dart:math';

class CalculatorEngine {
  
  static double calculate(double num1, double num2, String operation) {
    switch (operation) {
      case '+':
        return num1 + num2; // Operasi Tambah 
      case '-':
        return num1 - num2; // Operasi Kurang 
      case 'x':
        return num1 * num2; // Operasi Kali 
      case '÷':
        // Validasi pembagian dengan angka nol 
        if (num2 == 0) {
          throw Exception("pembagian dengan nol tidak diizinkan");
        }
        return num1 / num2; // Operasi Bagi 
      case '%':
        return num1 % num2; // Operasi Modulus 
      case '^':
        return pow(num1, num2).toDouble(); // Operasi Perpangkatan
      default:
        return 0;
    }
  }

  /// Fungsi khusus untuk operasi yang hanya membutuhkan satu input 
  static double calculateSingle(double num, String operation) {
    if (operation == '√') {
      if (num < 0) {
        throw Exception("Invalid input for square root");
      }
      return sqrt(num); // Operasi Akar Kuadrat
    }
    return num;
  }
}