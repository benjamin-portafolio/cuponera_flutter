import 'package:flutter/material.dart';

import 'presentation/navigation/app_shell.dart';

void main() {
  runApp(const CuponeraApp());
}

class CuponeraApp extends StatelessWidget {
  const CuponeraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cuponera',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const AppShell(),
    );
  }
}
