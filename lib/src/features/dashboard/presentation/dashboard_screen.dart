import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../audio/logic/audio_processor.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dbValue = ref.watch(currentDbProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Noise Monitor'),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Niveau Actuel',
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            dbValue.when(
              data: (value) => Text(
                '${value.toStringAsFixed(1)} dB',
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: _getColorForDb(value),
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (err, stack) => Text('Error: $err'),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                // Toggle recording or session
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Démarrer Session'),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColorForDb(double db) {
    if (db < 60) return Colors.green;
    if (db < 80) return Colors.orange;
    return Colors.red;
  }
}
