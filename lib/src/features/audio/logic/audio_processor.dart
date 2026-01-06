// ignore_for_file: unused_field

import 'dart:async';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Pseudo-implementation of Audio Logic

/// A-Weighting filter coefficients (Approximate for 48kHz)
/// In a real app, use a proper DSP library or IIR filter implementation.
class AWeightingFilter {
  List<double> filter(List<double> buffer) {
    // Placeholder: Return buffer as is for MVP mock,
    // or implement simple biquad filter logic here.
    return buffer;
  }
}

class AudioProcessor {
  final StreamController<double> _dbStreamController = StreamController.broadcast();
  Stream<double> get dbStream => _dbStreamController.stream;

  bool _isRecording = false;
  double _calibrationOffset = 0.0;

  void setCalibration(double offset) {
    _calibrationOffset = offset;
  }

  void start() {
    if (_isRecording) return;
    _isRecording = true;

    // In real app: Listen to audio_streamer package
    // For MVP implementation logic demonstration:
    _simulateAudioInput();
  }

  void stop() {
    _isRecording = false;
  }

  void _simulateAudioInput() {
    // Simulates processing loop
    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!_isRecording) {
        timer.cancel();
        return;
      }

      // 1. Generate dummy buffer (or get from Microphone)
      List<double> buffer = List.generate(1024, (_) => (Random().nextDouble() - 0.5) * 0.1);

      _processBuffer(buffer);
    });
  }

  void _processBuffer(List<double> buffer) {
    // 1. A-Weighting
    // var filtered = AWeightingFilter().filter(buffer);
    var filtered = buffer; // Skip for mock

    // 2. RMS Calculation
    double sumSquare = 0;
    for (var sample in filtered) {
      sumSquare += sample * sample;
    }
    double rms = sqrt(sumSquare / filtered.length);

    // Prevent log(0)
    if (rms < 0.000001) rms = 0.000001;

    // 3. Convert to dB
    double db = 20 * (log(rms) / ln10) + _calibrationOffset;

    // Normalize to typical range (e.g., +90dB offset to make it look like SPL)
    // Microphone raw input usually needs a huge offset to match SPL.
    db += 100.0;

    _dbStreamController.add(db);
  }
}

final audioProcessorProvider = Provider((ref) => AudioProcessor());

final currentDbProvider = StreamProvider<double>((ref) {
  final processor = ref.watch(audioProcessorProvider);
  processor.start();
  ref.onDispose(() => processor.stop());
  return processor.dbStream;
});
