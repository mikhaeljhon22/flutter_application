import 'package:flutter/material.dart';

class CalculatorView extends StatefulWidget {
  const CalculatorView({Key? key}) : super(key: key);

  @override
  _CalculatorViewState createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();
  double result = 0;

  void calculate(String operation) {
    setState(() {
      final a = double.tryParse(num1.text) ?? 0;
      final b = double.tryParse(num2.text) ?? 0;

      switch (operation) {
        case "add":
          result = a + b;
          break;
        case "subtract":
          result = a - b;
          break;
        case "multiply":
          result = a * b;
          break;
        case "divide":
          if (b != 0) {
            result = a / b;
          } else {
            result = double.nan; // hindari division by zero
          }
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: num1,
            decoration: const InputDecoration(labelText: "Number 1"),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: num2,
            decoration: const InputDecoration(labelText: "Number 2"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),

          // Tombol-tombol operasi
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => calculate("add"),
                child: const Text("+"),
              ),
              ElevatedButton(
                onPressed: () => calculate("subtract"),
                child: const Text("-"),
              ),
              ElevatedButton(
                onPressed: () => calculate("multiply"),
                child: const Text("×"),
              ),
              ElevatedButton(
                onPressed: () => calculate("divide"),
                child: const Text("÷"),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Text(
            "Result: $result",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
