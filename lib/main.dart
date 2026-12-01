import 'package:flutter/material.dart';
import 'app_services.dart';
import 'data/local/drift/app_database.dart';
import 'presentation/navigation/app_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CuponeraApp());
}

class CuponeraApp extends StatefulWidget {
  const CuponeraApp({this.services, super.key});
  final AppServices? services;
  @override
  State<CuponeraApp> createState() => _CuponeraAppState();
}

class _CuponeraAppState extends State<CuponeraApp> {
  AppDatabase? _db;
  Future<AppServices> _open() async {
    if (widget.services != null) return widget.services!;
    await _db?.close();
    final db = _db = AppDatabase.persistent();
    try {
      return await AppServices.open(db);
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'Cuponera',
          context: ErrorDescription('al abrir el almacenamiento local'),
        ),
      );
      rethrow;
    }
  }

  @override
  void dispose() {
    _db?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Cuponera',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      scaffoldBackgroundColor: Colors.white,
    ),
    home: AppShell(openServices: _open),
  );
}
