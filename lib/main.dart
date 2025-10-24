import 'package:flutter/material.dart';
import 'auto_generated/objectbox.dart';
import 'screens/demo_input_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initObjectBox();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ObjectBox Demo',
      theme: ThemeData(useMaterial3: true),
      home: const DemoInputPage(),
    );
  }
}