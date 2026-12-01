# Cuponera

Proyecto Flutter con un menú lateral que abre **Configuración de cupones**.
La pantalla tiene el contenido en blanco y todavía no ofrece acciones.

## Ejecutar

```sh
flutter pub get
flutter run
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
flutter analyze
flutter build web
```

El código de interfaz vive en `lib/presentation/`. Este incremento no instala
SQLite/Drift ni implementa operaciones de negocio. El análisis y las decisiones
se conservan en la bóveda Obsidian `Cuponera/analisis` de Google Drive.
