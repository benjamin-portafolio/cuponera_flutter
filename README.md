# Cuponera

Proyecto Flutter con el módulo **Distribuidores** y acceso a **Configuración de
cupones** (su contenido sigue vacío). SQLite/Drift conserva el catálogo y su
historia local con eventos transaccionales, exclusivamente en standalone.

## Usar Distribuidores

1. Abre el menú lateral y selecciona **Distribuidores**.
2. Pulsa **Añadir distribuidor**. Solo Nombre es obligatorio; dirección,
   teléfono, persona de contacto y notas son opcionales. Los nombres repetidos
   se permiten con aviso. Identidad, fechas y actividad se generan automáticamente.
3. Pulsa una fila para editarla; puedes vaciar los opcionales. Cancelar no guarda.
   Si la base cambió, cierra y abre de nuevo para revisarla.
4. El icono de papelera pide confirmar el nombre. **Eliminar** realiza una baja
   lógica: retira de la lista activa y conserva registro e historia. No hay
   pantalla de reactivación en este incremento.

Durante una escritura se bloquea el envío repetido y la cancelación. El éxito
se comunica después del commit; ante error se conservan los datos para
reintentar con la misma identidad de operación. Si un intento ya se confirmó
con otros datos, se pide cerrar/revisar el registro antes de editarlo.

## Ejecutar

```sh
flutter pub get
flutter run
```

### iOS

El proyecto requiere iOS 15.0 o posterior en Debug, Profile y Release para
compilar con el Xcode 27.2 de este entorno. Para ejecutar en el simulador:

```sh
flutter run -d "iPhone 17"
```

### Android y debug en VS Code

Abrir `/Users/benjamin/Projects/Cuponera` como carpeta del proyecto. Seleccionar
el dispositivo Android en la barra de Flutter y ejecutar **Cuponera (debug)**
con F5, o usar `flutter run -d emulator-5554` para el emulador actual.

La configuración local de VS Code usa el JDK 21 instalado en Homebrew para
importar Gradle. El JRE 25 incluido en la extensión Java produjo el error
`IllegalArgumentException: 25.0.4.1` con este proyecto. Si se cambia de equipo,
ajustar `java.import.gradle.java.home` en `.vscode/settings.json`. Tras cambiar
esta configuración, recargar la ventana de VS Code.

Si Android informa que `MainActivity` no existe aunque conserva el paquete,
volver a instalar el APK sin borrar los datos:

```sh
flutter build apk --debug
"$HOME/Library/Android/sdk/platform-tools/adb" install -r build/app/outputs/flutter-apk/app-debug.apk
```

## Validar

```sh
dart run build_runner build
dart run drift_dev schema dump lib/data/local/drift/app_database.dart drift_schemas/
flutter analyze
flutter test
flutter test integration_test/distributors_flow_test.dart -d "iPhone 17"
flutter build web
flutter build apk --debug
```

El esquema inicial es **v1**, exportado sin datos en
`drift_schemas/drift_schema_v1.json`: local_installations, events y distributors.
Nativo guarda cuponera.sqlite en documentos de la app; web usa el origen del
navegador. Bases desconocidas/versiones no soportadas se rechazan sin borrarlas.
No se crean cupones, lotes, usuarios ni sincronización remota.

Capas: presentation → comandos por módulo → payload tipado → LocalEventStore
transaccional → EventProcessor → handler con puerto de proyección → Drift →
Repository observable → UI. El dominio es independiente de Flutter/Drift.
`docs/distribuidores.md` documenta contratos, resultados y límites; para los
assets wasm/worker y regeneración web consulta `docs/web_sqlite_assets.md`.

El análisis y las decisiones se conservan en la bóveda Obsidian
`Cuponera/analisis` de Google Drive. Distribuidores sustituye stores/tiendas del
modelo propuesto; futuras FK de lotes serán distributor_id → distributors.id.
