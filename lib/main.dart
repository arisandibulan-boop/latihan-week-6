import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:week_10_firebase/pages/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yehezkiel Arisandi Bulan',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Text('Latihan Firebase'),
    );
  }
}
