import 'package:flutter/material.dart';
import '../../models/history_model.dart';
import '../../logic/calculator_engine.dart'; 
import 'widgets/calc_button.dart';
import 'widgets/calc_display.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // State untuk menyimpan angka mentah sebagai String
  String _num1 = ""; 
  String _num2 = ""; 
  int _activeInput = 1; // Menentukan kotak mana yang sedang diketik (1 atau 2)
  
  String _expression = ""; 
  String _result = "0";    
  List<CalculatorHistory> _history = [];

  // Logic: Menambahkan angka ke input yang sedang aktif
  void _onNumberPress(String val) {
    setState(() {
      if (_activeInput == 1) {
        if (_num1.length < 10) _num1 += val; // Limit 10 karakter agar tidak overflow
      } else {
        if (_num2.length < 10) _num2 += val;
      }
    });
  }

  // Logic: Menghapus satu karakter (Backspace)
  void _onDelete() {
    setState(() {
      if (_activeInput == 1 && _num1.isNotEmpty) {
        _num1 = _num1.substring(0, _num1.length - 1);
      } else if (_activeInput == 2 && _num2.isNotEmpty) {
        _num2 = _num2.substring(0, _num2.length - 1);
      }
    });
  }

  // Logic: Eksekusi Perhitungan via Engine [cite: 201-207]
  void _executeCalculation(String op) {
    // Validasi Minimal: Input Kosong [cite: 210]
    if (_num1.isEmpty || (_num2.isEmpty && op != '√')) {
      _showNotify("Input belum lengkap!", Colors.orange);
      return;
    }

    double n1 = double.tryParse(_num1) ?? 0;
    double n2 = double.tryParse(_num2) ?? 0;
    double res = 0;

    try {
      setState(() { 
        if (op == '√') {
          res = CalculatorEngine.calculateSingle(n1, op);
          _expression = "$op$n1";
        } else {
          res = CalculatorEngine.calculate(n1, n2, op);
          _expression = "$n1 $op $n2";
        }
        
        // Format hasil: hilangkan desimal jika bulat
        _result = res.toStringAsFixed(res.truncateToDouble() == res ? 0 : 2);
        
        // Simpan ke Riwayat [cite: 169]
        _history.insert(0, CalculatorHistory(
          firstNum: _num1, 
          secondNum: op == '√' ? "" : _num2,
          operation: op, 
          result: _result, 
          timestamp: DateTime.now(),
        ));
      });
    } catch (e) {
      // Validasi Minimal: Pembagian Nol & Akar Negatif [cite: 211]
      _showNotify(e.toString().replaceAll("Exception: ", ""), Colors.red);
    }
  }

  void _reset() {
    setState(() {
      _num1 = ""; _num2 = ""; _activeInput = 1;
      _result = "0"; _expression = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Pro Calculator SI'), 
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          // 1. Display Area
          CalcDisplay(expression: _expression, result: _result),
          
          // 2. Input Selector (Pengganti TextField)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                _buildInputBox(1, "Angka Pertama", _num1),
                const SizedBox(width: 12),
                _buildInputBox(2, "Angka Kedua", _num2),
              ],
            ),
          ),

          const Divider(height: 1),
          
          // 3. Custom Keypad Grid
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              color: Colors.grey[50],
              child: Column(
                children: [
                  _buildKeyRow(["7", "8", "9", "÷"]),
                  _buildKeyRow(["4", "5", "6", "x"]),
                  _buildKeyRow(["1", "2", "3", "-"]),
                  _buildKeyRow(["AC", "0", "⌫", "+"]),
                  _buildKeyRow(["%", "^", "√", "="], isSpecial: true),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Helper: Kotak Input Digital
  Widget _buildInputBox(int index, String label, String value) {
    bool isActive = _activeInput == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeInput = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isActive ? Colors.blueAccent.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive ? Colors.blueAccent : Colors.grey[300]!,
              width: isActive ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 11, color: isActive ? Colors.blueAccent : Colors.grey)),
              const SizedBox(height: 4),
              Text(
                value.isEmpty ? "0" : value, 
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: isActive ? Colors.black : Colors.grey[400]
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Helper: Baris Tombol
  Widget _buildKeyRow(List<String> labels, {bool isSpecial = false}) {
    return Expanded(
      child: Row(
        children: labels.map((label) {
          return CalcButton(
            label: label,
            color: _getBtnColor(label),
            onPressed: () => _handleInteraction(label),
          );
        }).toList(),
      ),
    );
  }

  Color _getBtnColor(String label) {
    if (label == "AC") return Colors.redAccent;
    if (label == "⌫") return Colors.orange;
    if (["+", "-", "x", "÷", "=", "%", "^", "√"].contains(label)) return Colors.blueAccent;
    return Colors.blueGrey[800]!;
  }

  void _handleInteraction(String label) {
    if (RegExp(r'[0-9]').hasMatch(label)) {
      _onNumberPress(label);
    } else if (label == "⌫") {
      _onDelete();
    } else if (label == "AC") {
      _reset();
    } else if (label == "=") {
      _showNotify("Pilih operasi (+, -, x, ÷, dll)", Colors.blueAccent);
    } else {
      _executeCalculation(label);
    }
  }

  void _showNotify(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: color, behavior: SnackBarBehavior.floating),
    );
  }
}