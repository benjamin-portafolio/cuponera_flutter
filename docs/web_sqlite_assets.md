# SQLite en web

`web/sqlite3.wasm` procede del release oficial `sqlite3-3.5.2` de
https://github.com/simolus3/sqlite3.dart/releases/tag/sqlite3-3.5.2.
`sqlite3` está fijado a 3.5.2 para conservar compatibilidad del módulo wasm.
Las licencias Dart de SQLite y Drift se conservan en `docs/licenses/`.
SQLite está en dominio público; no se incluyen bases de datos en el repositorio.

El worker se compila desde `tool/drift_worker.dart` con las mismas dependencias
de `pubspec.lock`. No usar el worker precompilado del release Drift 2.34.0 con
este wasm: la revisión interactiva detectó un import incompatible `xFileControl`.

Para regenerar después de resolver dependencias:

```sh
dart compile js -O4 --no-source-maps -o web/drift_worker.dart.js tool/drift_worker.dart
curl -fL -o web/sqlite3.wasm https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.5.2/sqlite3.wasm
flutter build web
```

Al actualizar SQLite, actualizar juntos la dependencia, el wasm y el worker,
y verificar alta/reapertura en navegador. Servir wasm con `application/wasm`.
Drift selecciona OPFS o IndexedDB según navegador; se rechaza el fallback en
memoria. El almacenamiento pertenece al origen del navegador (protocolo, host
y puerto): borrar datos del sitio lo elimina. Para un piloto, preferir la app
nativa; no se ha acreditado concurrencia de varias pestañas/navegadores.

Guía oficial: https://drift.simonbinder.eu/platforms/web/.
