import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/bangun_datar_bloc.dart';
import '../bloc/bangun_datar_event.dart';
import '../bloc/bangun_datar_state.dart';

class PersegiPanjangPage extends StatefulWidget {
  const PersegiPanjangPage({super.key});

  @override
  State<PersegiPanjangPage> createState() => _PersegiPanjangPageState();
}

class _PersegiPanjangPageState extends State<PersegiPanjangPage> {
  final TextEditingController panjangController = TextEditingController();
  final TextEditingController lebarController = TextEditingController();

  @override
  void dispose() {
    panjangController.dispose();
    lebarController.dispose();
    super.dispose();
  }

  double _toDouble(String value) => double.tryParse(value) ?? 0;

  void _hitungLuas() {
    context.read<BangunDatarBloc>().add(
          HitungLuasEvent(
            _toDouble(panjangController.text),
            _toDouble(lebarController.text),
          ),
        );
  }

  void _hitungKeliling() {
    context.read<BangunDatarBloc>().add(
          HitungKelilingEvent(
            _toDouble(panjangController.text),
            _toDouble(lebarController.text),
          ),
        );
  }

  void _reset() {
    panjangController.clear();
    lebarController.clear();
    context.read<BangunDatarBloc>().add(ResetEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Persegi Panjang"),
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: panjangController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Panjang",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.straighten),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: lebarController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Lebar",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.straighten),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _hitungLuas,
                    icon: const Icon(Icons.calculate),
                    label: const Text("Hitung Luas"),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _hitungKeliling,
                    icon: const Icon(Icons.calculate),
                    label: const Text("Hitung Keliling"),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: BlocBuilder<BangunDatarBloc, BangunDatarState>(
                  builder: (context, state) {
                    if (state is BangunDatarHasil) {
                      return Text(
                        state.hasil,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      );
                    }
                    return const Text(
                      "Masukkan nilai dan tekan tombol hitung",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    );
                  },
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: const Text(
                "RESET",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}