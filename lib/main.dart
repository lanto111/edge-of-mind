import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'screens/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Uses native Firebase config files:
  // - Android: android/app/google-services.json
  // - iOS: ios/Runner/GoogleService-Info.plist
  await Firebase.initializeApp();

  runApp(const EdgeOfMindApp());
}

class EdgeOfMindApp extends StatelessWidget {
  const EdgeOfMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Edge of Mind',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const AuthGate(),
    );
  }
}
