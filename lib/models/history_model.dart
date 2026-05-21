class CalculatorHistory {
  final String firstNum;     // Angka pertama
  final String secondNum;    // Angka kedua
  final String operation;    // Simbol operasi (+, -, x, /, %, ^)
  final String result;       // Hasil perhitungan
  final DateTime timestamp;  // Waktu saat perhitungan dilakukan

  // Constructor: Digunakan untuk membuat objek riwayat baru
  CalculatorHistory({
    required this.firstNum,
    required this.secondNum,
    required this.operation,
    required this.result,
    required this.timestamp,
  });

  // Method tambahan untuk mempermudah menampilkan format di UI
  String get fullEquation => "$firstNum $operation $secondNum = $result";
}