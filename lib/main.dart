import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Database, Background Service, etc. here later

  runApp(const ProviderScope(child: NoiseApp()));
}
