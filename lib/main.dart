import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'REPASO 2 MOVILES',
            style: TextStyle(color: Colors.white),
          ),
          leading: Icon(Icons.calculate, color: Colors.white),
          centerTitle: true,
          backgroundColor: Colors.purple,
        ),
        body: const calculadoranumeros(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class calculadoranumeros extends StatefulWidget {
  const calculadoranumeros({super.key});

  @override
  State<calculadoranumeros> createState() => _calculadoranumerosState();
}

class _calculadoranumerosState extends State<calculadoranumeros> {
  final TextEditingController numeroController = TextEditingController();
  String resultado = "";

  // Método para verificar si el número es Armstrong
  bool esNumeroArmstrong(int numero) {
    String numeroStr = numero.toString();
    int numCifras = numeroStr.length;

    int suma = numeroStr
        .split('')
        .map((d) => int.parse(d))
        .map((d) => d * (pow(d, numCifras - 1) as int))
        .reduce((a, b) => a + b);

    return suma == numero;
  }

  void calcular() {
    setState(() {
      if (numeroController.text.isEmpty) {
        resultado = "Por favor ingresa un número.";
        return;
      }

      int numero = int.parse(numeroController.text);
      if (esNumeroArmstrong(numero)) {
        resultado = "$numero SI CUMPLE";
      } else {
        resultado = "$numero NO CUMPLE";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Verificar Número",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: numeroController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Ingresa un número",
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: calcular, child: const Text("Calcular")),
          const SizedBox(height: 20),
          Text(
            resultado,
            style: const TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
