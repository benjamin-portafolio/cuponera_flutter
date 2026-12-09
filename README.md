# Cuponera

Proyecto Flutter con **Datos del negocio**, **Distribuidores**, **Promociones** y
**Configuración de cupones** con emisión atómica, consulta y PDF, además de
**Cupones** con resumen, filtros y detalle histórico. SQLite/Drift conserva los
catálogos y su historia local con eventos transaccionales en standalone.

## Escanear y canjear

Al abrir aparece **Escanear cupón**. Permite la cámara, encuadra las barras,
revisa el beneficio/condiciones/vigencia y pulsa **Confirmar canje**. Vuelve al inicio
con confirmación después de guardar. **Cancelar** no consume. **Ingresar código
manualmente** permite consultar sin cámara; se aplican las mismas reglas.

Un cupón emitido y vigente puede canjearse sin marcar entrega. Vencido, aún no
vigente, desconocido, muestra y ya canjeado muestran mensajes propios; el último
incluye fecha/hora. La cámara se pausa al detectar y al pasar a segundo plano;
linterna si el dispositivo la admite y guía para permisos denegados. Reintentar
un error conserva la misma operación y no duplica el canje.

Canje de uso único en **una misma base local**. Emisión y canje deben usar esa
base; equipos offline independientes no comparten la exclusión. No hay reversión
de canje. Cámara nativa Android/iOS/macOS; web requiere HTTPS/localhost y permisos.
Linux/Windows conservan captura manual. Lector web empaquetado, sin CDN.
Detalles y límites: [Escaneo y canje](docs/canje.md).

## Consultar cupones

Menú → **Cupones** muestra emitidos, disponibles, canjeados, vencidos y aún no
vigentes de esta base. Busca por folio, promoción, beneficio, distribuidor o lote;
abre **Filtros** para elegir distribuidor, promoción y fechas de emisión.
Las etiquetas de estado filtran el listado paginado. Toca una fila para consultar
condiciones originales, vigencia e historial; volver conserva los filtros.
Consultar no consume ni modifica el cupón. Los conteos se actualizan con los
canjes y el paso del tiempo; canjeados conserva su estado al vencer el lote.
Detalles: [Consulta de cupones](docs/consulta_cupones.md).

## Usar Datos del negocio

1. Menú lateral → **Datos del negocio**.
2. Captura **Nombre del negocio** (obligatorio), descripción, dirección,
   horario de atención, teléfono y **Enlace de Google Maps** (opcionales). Horario libre, admite varias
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

Pega el enlace de **Compartir** en Google Maps (corto o completo) en el campo opcional.
Se conserva al guardar y reabrir. Cada nueva emisión congela esa liga y genera un QR
**Ubicación** con exactamente ese enlace; si está vacío, omite el QR. Editar o borrar
la liga afecta solo emisiones futuras. Al escanear se abre la URL de Google, sin
páginas intermedias de Cuponera; la app nativa depende del lector y del teléfono.

## Usar Configuración de cupones

1. Ejecuta `flutter run` y abre menú → **Configuración de cupones**. Da de alta
   al menos una promoción y un distribuidor activos desde sus catálogos, y guarda
   **Datos del negocio**. Configuración muestra el negocio que se imprimirá.
2. Escribe nombre/referencia, inicio (hoy en America/Mexico_City) y caducidad.
   Usa calendario o dd/mm/aaaa. La caducidad incluye todo ese día local.
3. Selecciona las promociones comunes. En **Cupones por distribuidor**, escribe
   una cantidad base por promoción. Marca **Seleccionar todos los activos** y
   desmarca las excepciones; también puedes seleccionar distribuidores uno por uno.
   Pulsa **Aplicar a seleccionados** para reemplazar sus cantidades y después
   ajusta cada combinación si hace falta. Los excluidos conservan su captura y
   no aportan al total. Enteros, 0 omite esa combinación; máximo 1.000 por emisión.
   Las cantidades base empiezan en 0 y corresponden al borrador actual; preparar
   otra emisión las reinicia. Aplicar o cambiar la selección exige otra vista previa.
4. Elige **Taquería**, **Clásica** o **Contemporánea**, y Carta/A4. Taquería es
   la opción inicial y acomoda **cuatro cupones por hoja**; las otras dos, dos.
   Abre **Vista previa**: solo muestras reservadas sin valor.
   Vuelve, pulsa **Emitir cupones y generar PDF** y confirma el resumen.
5. El commit crea todos los lotes/cupones juntos y después abre su PDF. Desde
   **Emisiones guardadas** consulta lotes/folios y genera, comparte/descarga o imprime.
   Si falla el PDF, regénéralo desde esa emisión sin volver a emitir.

Cada cupón concede una sola promoción y un uso; conserva snapshot del distribuidor,
beneficio, condiciones, vigencia y los seis datos del negocio. Nuevas emisiones: código Code 128 de exactamente
12 dígitos decimales aleatorios seguros, sin prefijos; el folio visible contiene
el mismo número y el UUID interno permanece independiente. Códigos y folios
anteriores conservan su formato original. La reimpresión conserva esos datos y no aumenta
emitidos. PDF no marca entrega: queda pendiente. No hay edición de lo emitido.

Plantillas doblables: Taquería abre a 190 × 60 mm y queda de 95 × 60 mm;
Clásica y Contemporánea abren a 190 × 120 mm y quedan de 95 × 120 mm.
Imprime por un solo lado, recorta el contorno y dobla hacia atrás por el centro,
dejando ambas caras impresas al exterior. El frente destaca negocio, beneficio y
vigencia; el reverso reúne contacto, condiciones y barras. Datos desde snapshots;
nombre y menú no están incrustados en el arte. Opcionales ausentes omitidos.
Los textos se miden completos y, si no caben, se bloquea la vista previa:
revisa el contenido o elige una plantilla mayor antes de emitir.
Cambiar negocio, plantilla o papel invalida la revisión. Las emisiones históricas
mantienen su diseño, incluida Taquería anterior de tres por hoja. Imprime al 100 % con el papel elegido. Se requiere validación física
con impresora/lector; la validación digital no la sustituye. Escaneo y canje local ya están implementados. No hay identificación de personas,
cancelación ni autoridad común entre bases offline.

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
snapshots; editar el catálogo no cambia cupones ya emitidos. Canje/escaneo local disponibles desde Inicio.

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

El esquema actual es **v10** de diez tablas, exportado sin datos en
`drift_schemas/drift_schema_v10.json`. Añade el enlace opcional de Google Maps
al perfil y su snapshot por lote. v9→v10 conserva historia, identidades, cupones
y canjes; las ubicaciones anteriores quedan NULL. Migraciones conservadoras
desde v1–v9 con rollback verificado sobre datos sintéticos.
Perfil v2 compatible con v1; emisión con ubicación v5, sin ella v3/v4;
lectura histórica v1/v2 conservada. Exportaciones anteriores conservadas.
No reinstales ni
borres la base. Nativo guarda cuponera.sqlite en documentos; web usa el origen del
navegador. Bases desconocidas/versiones futuras se rechazan sin borrarlas.
No se crean usuarios, event_refs ni sincronización remota. Fuentes, lector de
barras y visor PDF web se incluyen localmente con licencias.

Capas: presentation → comandos por módulo → payload tipado → LocalEventStore
transaccional → EventProcessor → handler con puerto de proyección → Drift →
Repository observable → UI. El dominio es independiente de Flutter/Drift.
`docs/distribuidores.md` documenta contratos, resultados y límites; para los
assets wasm/worker y regeneración web consulta `docs/web_sqlite_assets.md`.

El análisis y las decisiones se conservan en la bóveda Obsidian
`Cuponera/analisis` de Google Drive. Distribuidores sustituye stores/tiendas del
modelo propuesto; la FK de lotes es distributor_id → distributors.id.
