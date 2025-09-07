import 'package:flutter/material.dart';
import 'anagramas_vista.dart';

void main() {
  runApp(const VerificadorAnagramasApp());
}

class VerificadorAnagramasApp extends StatelessWidget {
  const VerificadorAnagramasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Verificador de Anagramas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const AnagramasVista(), // aquí carga la vista
    );
  }
}
