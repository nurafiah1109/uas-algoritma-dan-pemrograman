
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Nur Afiah',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF171522),
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String input = '';
  String result = '0';

  void tombolDitekan(String value) {
    setState(() {
      if (value == 'AC') {
        input = '';
        result = '0';
      } else if (value == 'DEL') {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
      } else if (value == '=') {
        hitung();
      } else {
        input += value;
      }
    });
  }

  void hitung() {
    try {
      final ekspresi = input.replaceAll('×', '*')
          .replaceAll('÷', '/');

      final hasil = Evaluator().calculate(ekspresi);

      result = hasil % 1 == 0
          ? hasil.toInt().toString()
          : hasil.toString();
    } catch (e) {
      result = 'Error';
    }
  }

  Widget tombol(String text) {
    final operator = ['+', '-', '×', '÷', '%'];
    final khusus = ['AC', 'DEL'];

    Color warna = const Color(0xFF302B3B);

    if (text == '=') {
      warna = const Color(0xFFE98AB5);
    } else if (operator.contains(text) ||
        khusus.contains(text)) {
      warna = const Color(0xFF514054);
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: warna,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20),
          ),
          onPressed: () => tombolDitekan(text),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                'MY CALCULATOR',
                style: TextStyle(
                  color: Color(0xFFF7B7D2),
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Nur Afiah',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const Text(
                'NIM: D0426012',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),

              const Spacer(),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF252231),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      input.isEmpty ? '0' : input,
                      style: const TextStyle(
                        fontSize: 25,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      result,
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              ...[
                ['AC', 'DEL', '%', '÷'],
                ['7', '8', '9', '×'],
                ['4', '5', '6', '-'],
                ['1', '2', '3', '+'],
                ['00', '0', '.', '='],
              ].map(
                (baris) => Row(
                  children: baris.map((item) {
                    return tombol(item);
                  }).toList(),
                ),
              ),

              const Spacer(),

              const Text(
                'Dibuat menggunakan Dart + Flutter',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

// Evaluator untuk menghitung operasi matematika
class Evaluator {
  late String expression;
  int position = 0;

  double calculate(String value) {
    expression = value.replaceAll(' ', '');
    position = 0;

    final result = parseExpression();

    if (position != expression.length ||
        !result.isFinite) {
      throw FormatException('Ekspresi tidak valid');
    }

    return result;
  }

  double parseExpression() {
    double value = parseTerm();

    while (position < expression.length) {
      String op = expression[position];

      if (op != '+' && op != '-') break;
      position++;

      double next = parseTerm();

      value = op == '+' ? value + next : value - next;
    }

    return value;
  }

  double parseTerm() {
    double value = parseNumber();

    while (position < expression.length) {
      String op = expression[position];

      if (op != '*' && op != '/') break;
      position++;

      double next = parseNumber();

      if (op == '/') {
        if (next == 0) {
          throw Exception('Tidak bisa membagi nol');
        }
        value /= next;
      } else {
        value *= next;
      }
    }

    return value;
  }

  double parseNumber() {
    int start = position;

    if (position < expression.length &&
        (expression[position] == '-' ||
         expression[position] == '+')) {
      position++;
    }

    while (position < expression.length &&
        (RegExp(r'[0-9.]').hasMatch(expression[position]))) {
      position++;
    }

    if (start == position) {
      throw FormatException('Angka tidak valid');
    }

    return double.parse(
      expression.substring(start, position),
    );
  }
}
