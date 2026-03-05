import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: KalkulatorSederhana(),
  ));
}

class KalkulatorSederhana extends StatefulWidget {
  const KalkulatorSederhana({super.key});

  @override
  State<KalkulatorSederhana> createState() => _KalkulatorSederhanaState();
}

class _KalkulatorSederhanaState extends State<KalkulatorSederhana> {

  final TextEditingController _input1 = TextEditingController();
  final TextEditingController _input2 = TextEditingController();
  String _hasil = "Hasil akan muncul di sini";

  void _hitungKubus() {
    double sisi = double.tryParse(_input1.text) ?? 0.0;
    double volume = sisi * sisi * sisi;
    setState(() => _hasil = "Volume Kubus: ${volume.toStringAsFixed(2)}");
  }

  void _hitungTabung() {
    double r = double.tryParse(_input1.text) ?? 0.0;
    double t = double.tryParse(_input2.text) ?? 0.0;
    double volume = pi * (r * r) * t;
    setState(() => _hasil = "Volume Tabung: ${volume.toStringAsFixed(2)}");
  }

  void _hitungKerucut() {
    double r = double.tryParse(_input1.text) ?? 0.0;
    double t = double.tryParse(_input2.text) ?? 0.0;
    double volume = (1 / 3) * pi * (r * r) * t;
    setState(() => _hasil = "Volume Kerucut: ${volume.toStringAsFixed(2)}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Kalkulator Volume')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _input1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nilai 1 (Panjang Sisi / Jari-jari)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _input2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nilai 2 (Tinggi - Kosongkan jika Kubus)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            // Tiga tombol berjejer menyamping
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _hitungKubus,
                  child: const Text('Kubus'),
                ),
                ElevatedButton(
                  onPressed: _hitungTabung,
                  child: const Text('Tabung'),
                ),
                ElevatedButton(
                  onPressed: _hitungKerucut,
                  child: const Text('Kerucut'),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              _hasil,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
