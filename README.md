# Cuponera

Proyecto Flutter con **Datos del negocio**, **Distribuidores**, **Promociones** y
**Configuración de cupones** con emisión atómica, consulta y PDF. SQLite/Drift conserva los
catálogos y su historia local con eventos transaccionales en standalone.

## Usar Datos del negocio

1. Menú lateral → **Datos del negocio**.
2. Captura **Nombre del negocio** (obligatorio), descripción, dirección,
   horario de atención y teléfono (opcionales). Horario libre, admite varias
   líneas; el teléfono conserva prefijos, ceros y extensiones.
3. Pulsa **Guardar**. Al volver a abrir, se precargan los datos guardados para editar.
   Los textos se recortan y los opcionales vacíos se guardan como NULL.
4. **Recargar datos guardados** pide confirmar el descarte del borrador.
   Una revisión modificada externamente exige recargar antes de guardar.

Hay un perfil por base local y no se crea hasta el primer guardado válido.
Sin cambios no se agrega historia; durante el guardado se bloquea doble envío.
Ante un error se conserva el intento completo para reintentar; recargar permite
revisar lo persistido y volver a editar. El PDF Comercial imprime los datos del
negocio desde snapshots por lote; editar el perfil afecta solo emisiones futuras. Detalles: [Perfil del negocio](docs/negocio.md).

## Usar Configuración de cupones

1. Ejecuta `flutter run` y abre menú → **Configuración de cupones**. Da de alta
   al menos una promoción y un distribuidor activos desde sus catálogos, y guarda
   **Datos del negocio**. Configuración muestra el negocio que se imprimirá.
2. Escribe nombre/referencia, inicio (hoy en America/Mexico_City) y caducidad.
   Usa calendario o dd/mm/aaaa. La caducidad incluye todo ese día local.
3. Selecciona las promociones comunes y añade distribuidores. Captura enteros
   por combinación; 0 omite esa combinación. Consulta totales. Máximo 1.000 por emisión.
4. Elige Carta/A4 y abre **Vista previa**: solo muestras DEMO sin valor.
   Vuelve, pulsa **Emitir cupones y generar PDF** y confirma el resumen.
5. El commit crea todos los lotes/cupones juntos y después abre su PDF. Desde
   **Emisiones guardadas** consulta lotes/folios y genera, comparte/descarga o imprime.
   Si falla el PDF, regénéralo desde esa emisión sin volver a emitir.

Cada cupón concede una sola promoción y un uso; conserva snapshot del distribuidor,
beneficio, condiciones, vigencia y los cinco datos del negocio. Nuevas emisiones: código Code 128 de exactamente
12 dígitos decimales aleatorios seguros, sin prefijos; el folio visible contiene
el mismo número y el UUID interno permanece independiente. Códigos y folios
anteriores conservan su formato original. La reimpresión conserva esos datos y no aumenta
emitidos. PDF no marca entrega: queda pendiente. No hay edición de lo emitido.

Diseño Comercial con nombre/descripción, beneficio destacado y dirección/horario/
teléfono (opcionales ausentes omitidos). Tarjetas a todo el ancho, margen de 12 mm,
guías y aproximadamente 2–3 por hoja; la muestra con todos los datos da dos.
Textos largos reducen la cantidad por página; no se recortan condiciones. Una tarjeta
que excede una hoja impide la vista previa: revisa los textos del negocio y de la promoción antes
de emitir. Cambiar el negocio invalida la vista previa y exige revisarla otra vez. Imprime al 100 % con el papel elegido. Se requiere validación física
con impresora/lector; la validación digital no la sustituye. No hay escaneo/canje,
identificación de personas, cancelación ni autoridad común entre bases offline.

Detalles: [Emisión y PDF](docs/cupones.md). Muestras no canjeables reproducibles:
`dart run tool/coupon_pdf_fixture.dart`.

## Usar Promociones

1. Menú lateral → **Promociones** → **Añadir promoción**.
2. Captura nombre y beneficio/producto, ambos obligatorios. Descripción de qué
   incluye y condiciones son opcionales. No se piden identificadores técnicos.
3. Guarda sin fechas: la vigencia se configurará exclusivamente por lote y
   será común a todos sus cupones, independientemente de la promoción.
4. Pulsa una fila para editar datos precargados. Guardar sin cambios no crea un
   evento. Una revisión modificada desde la apertura exige cerrar/revisar.
5. Papelera → confirmar el nombre → **Eliminar** realiza baja lógica: oculta
   la promoción y conserva ambas filas y el historial. Cancelar no guarda.

Un beneficio pertenece exclusivamente a su promoción: editarlo no cambia
otras. Nombre/beneficio se recortan; descripción/condiciones vacías se guardan
como texto vacío, sin inventar contenido. El formulario bloquea doble envío y
cancelación durante el commit; conserva datos e identidad del intento ante
error. No hay reactivación, borrado físico, descuentos calculados ni importes.
La vigencia se configura en el lote al emitir. Emisión y PDF conservan sus propios
snapshots; editar el catálogo no cambia cupones ya emitidos. Canje/escaneo siguen pendientes.

Detalles y evidencia: [Promociones](docs/promociones.md).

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
dart run drift_dev schema generate drift_schemas/ test/generated/
flutter analyze
flutter test
flutter test integration_test -d "iPhone 17"
flutter build web
flutter build apk --debug
```

El esquema actual es **v6** de nueve tablas, exportado sin datos en
`drift_schemas/drift_schema_v6.json`. Amplía coupon_batches con seis columnas
nullable para cinco datos del negocio y su evento fuente, y CHECK de plantilla.
v5→v6 conserva las columnas anteriores y añade NULL en emisiones históricas,
sin completarlas con el perfil actual. Se conservan exportaciones v1–v5 y helpers.
Migraciones desde v1/v2/v3/v4/v5 conservan instalación, identidades, revisiones, secuencias e historia;
v2 también retira los defaults de campaigns. No reinstales ni borres la base.
Nativo guarda cuponera.sqlite en documentos; web usa el origen del navegador.
Bases desconocidas/versiones no soportadas se rechazan sin borrarlas. No se crean
canjes, usuarios, event_refs ni sincronización remota. Fuentes y visor PDF se incluyen
localmente con licencias; imprimir/compartir depende del sistema.

Capas: presentation → comandos por módulo → payload tipado → LocalEventStore
transaccional → EventProcessor → handler con puerto de proyección → Drift →
Repository observable → UI. El dominio es independiente de Flutter/Drift.
`docs/distribuidores.md` documenta contratos, resultados y límites; para los
assets wasm/worker y regeneración web consulta `docs/web_sqlite_assets.md`.

El análisis y las decisiones se conservan en la bóveda Obsidian
`Cuponera/analisis` de Google Drive. Distribuidores sustituye stores/tiendas del
modelo propuesto; la FK de lotes es distributor_id → distributors.id.
