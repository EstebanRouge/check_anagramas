import 'package:flutter/material.dart';

class AnagramasVista extends StatefulWidget {
  const AnagramasVista({super.key});

  @override
  State<AnagramasVista> createState() => _AnagramasVistaState();
}

class _AnagramasVistaState extends State<AnagramasVista> {
  final _txtA = TextEditingController();
  final _txtB = TextEditingController();
  String _resultado = "";

  String _normalizar(String s) {
    String out = s.toLowerCase();
    out = out.replaceAll(RegExp(r'[^a-záéíóúüñ]'), '');
    out = out
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ü', 'u');
    return out;
  }

  String _ordenarCaracteres(String s) {
    final chars = s.split('');
    chars.sort();
    return chars.join();
  }

  bool _sonAnagramas(String a, String b) {
    final na = _ordenarCaracteres(_normalizar(a));
    final nb = _ordenarCaracteres(_normalizar(b));
    return na.isNotEmpty && na == nb;
  }

  void _verificar() {
    final a = _txtA.text;
    final b = _txtB.text;

    if (a.trim().isEmpty || b.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('⚠️ Ingresa ambas frases')));
      return;
    }

    final esAnagrama = _sonAnagramas(a, b);

    setState(() {
      _resultado = esAnagrama ? '✅ Son anagramas' : '❌ No son anagramas';
    });
  }

  void _limpiar() {
    _txtA.clear();
    _txtB.clear();
    setState(() => _resultado = '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificador de Anagramas'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _txtA,
              decoration: const InputDecoration(
                labelText: 'Primera palabra o frase',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _txtB,
              decoration: const InputDecoration(
                labelText: 'Segunda palabra o frase',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _verificar,
                    child: const Text('Verificar'),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _limpiar,
                  child: const Text('Limpiar'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              _resultado,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
