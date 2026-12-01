// Compile against pubspec.lock so the worker and sqlite3.wasm use matching APIs.
import 'package:drift/wasm.dart';

void main() => WasmDatabase.workerMainForOpen();
