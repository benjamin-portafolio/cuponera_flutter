# Configuración, emisión y PDF

## QR de ubicación (2026-12-08)

Datos del negocio permite guardar **Enlace de Google Maps** opcional (Compartir). Nuevas emisiones lo congelan por lote en esquema v10; con enlace usan evento v5, sin él conservan v3/v4. El QR Ubicación contiene exactamente la URL guardada, sin expansión/reescritura ni páginas de Cuponera. Si falta, no se imprime QR ni etiqueta; editar/eliminar el perfil no altera reimpresiones históricas. Code 128 y canje mantienen su función.

PDF mantiene capacidades Carta/A4: Taquería cuatro por hoja, Taquería histórica tres y otras dos. Reutiliza el generador existente; QR en blanco/negro con margen de silencio. `tool/coupon_pdf_fixture.dart` produce variantes sin enlace, `short-` y `full-`; `tool/verify_coupon_pdf.py` verifica 30 PDF, 210 barras y 140 QR exactos. Prueba física de apertura con celular pendiente.

## Selección y cantidades base — 2026-12-08

Configuración permite **Seleccionar todos los activos**, excluir individualmente
y volver a incluir sin perder cantidades del borrador. La casilla general indica
selección completa, parcial o vacía. Actúa sobre los activos conocidos al pulsar;
las altas posteriores se incorporan desmarcadas. Una selección modificada en el
catálogo permanece visible con aviso y puede quitarse; la emisión conserva la
validación transaccional de su revisión original.

**Cupones por distribuidor** muestra una cantidad base por promoción seleccionada.
**Aplicar a seleccionados** valida todas las bases antes de modificar cantidades,
y reemplaza únicamente las combinaciones de promociones/distribuidores
seleccionados. Permite ajustes individuales posteriores. Desmarcar no borra datos
del borrador; filas excluidas tienen campos deshabilitados y no suman ni se emiten.

Valores enteros de 0 a 1.000; el límite conjunto de emisión sigue siendo 1–1.000.
Si la suma supera el máximo se indica en pantalla y la validación de dominio impide
vista previa/emisión. Las bases sin aplicar no forman parte del borrador emitido
ni bloquean la vista previa. Aplicar bases o cambiar selección/cantidades invalida
la revisión anterior. Las bases empiezan en 0 y se reinician al preparar otra
emisión; no se guardan como preferencias del catálogo o de futuras sesiones.

Cambio de presentación sobre **v9 de diez tablas**, sin migración, evento nuevo
ni modificación de snapshots, códigos, reintentos o reimpresión histórica.

Actualización 2026-12-04: el PDF omite el sufijo visual de zona horaria en ambas
plantillas, incluida regeneración histórica. Conserva horario del negocio, fechas
inclusivas, leyendas almacenadas y límites de vigencia/canje; sin migración ni
cambio de eventos/identidades. Tres composiciones doblables Carta siguen propuestas
sin integrar: `tool/folded_coupon_proposals.py` genera muestras ficticias a escala
en `output/pdf/propuestas-cupones-doblables-carta.pdf` (3, 2 y 4 por hoja con esos
textos), con guías y una sola cara de impresión al 100 %.

Actualización 2026-12-03: el esquema vigente es v7 y el canje local ya existe;
ver [Escaneo y canje](canje.md). No se exige entrega del lote para canjear.
Los detalles v6 de este documento describen la incorporación histórica del negocio.

Implementado el 2026-12-02. Menú → Configuración de cupones. Requiere catálogos
activos; no modifica el POS. Uso paso a paso en el README del proyecto.

## Reglas y recuperación

Referencia y caducidad obligatorias; inicio hoy en America/Mexico_City, editable.
Fechas de calendario 1900–2100, fin de UI inclusivo convertido al siguiente día
local exclusivo, guardado en UTC ms junto con fechas locales/zona/leyenda.
La lectura histórica usa los límites guardados, sin reinterpretarlos con otra tzdb.

Selección común de promociones y matriz por distribuidor/promoción. Cada cupón
concede una sola promoción y un uso. Enteros >=0; detalles cero/lotes vacíos omitidos.
Total entre 1 y 1.000 por operación: límite técnico inicial de memoria/maquetación.

Vista previa obligatoria con códigos DEMO y resumen antes de confirmar. Cambiar
campos invalida la revisión. El comando preparado conserva identidad, instante y
todas las identidades/folios/códigos mientras se reintenta; UI bloquea doble envío.
Validación de catálogos dentro de transacción. Cambio de catálogo conocido revierte
el conjunto y permite reconfigurar. Error de resultado incierto conserva el intento:
reintentar recupera el commit original y no emite de nuevo.

Éxito solo tras commit. Después se genera el PDF desde proyecciones persistidas.
Si falla, consulta Emisiones guardadas → emisión → Generar/ver PDF. Reimprimir
no modifica eventos, identidades, folios, condiciones, vigencia ni cantidades. No
hay edición de cupones emitidos. Exportar/imprimir no registra entrega: prepared.

## Capas y esquema v6

- domain/coupons: calendario/vigencia, matriz y snapshots inmutables; sin Flutter/Drift.
- application/commands/coupons: preparación inmutable y CouponCommandService.
- application/events: CouponsIssuedPayload v3 (decoders históricos v1/v2), EventProcessor, CouponEventHandler
  y puerto CouponProjectionStore. Agregado coupon_issuance, evento coupons_issued.
- data/local/drift: mismo LocalEventStore transaccional; proyección de las tres
  tablas nuevas. Repositorio carga únicamente snapshots y orden persistidos.
- application/ports/CouponPdfExporter y CouponIdentityGenerator separan adaptadores.
- presentation/coupon_configuration: formulario, revisión, consulta y PDF nativo.

Nueve tablas: local_installations, events, distributors, benefits, campaigns,
coupon_batches, coupon_batch_promotions, coupons y business_profile. Un evento agrupa todos los lotes,
uno por distribuidor. Cantidades derivadas de cupones tipados y proyectadas en
issued_count. FK/PK/UNIQUE garantizan pertenencia, identidad, token, folio, promoción
única y posiciones. Handler valida sumas, catálogos/revisiones/snapshots e idempotencia.

v3→v4 añade solo las tres últimas. v2→v4 además conserva la migración que retira
los defaults de campaigns; v1→v4 añade catálogo sin fechas. Transacción y FK check;
fallo revierte DDL/filas/user_version. No reinicia instalación, historia ni secuencias.
Exportaciones v1–v6 sin datos en drift_schemas y helpers de test. Esquemas ajenos
se rechazan; no usar borrado/reinstalación como migración.

v5 añadió el perfil. v5→v6 reconstruye solo coupon_batches: seis columnas
nullable (evento fuente y cinco datos), CHECK de plantilla/snapshot, valores
anteriores exactos y nuevos NULL en historia. Conserva hijos, índices y FK; no
modifica cupones/folios/eventos/perfil. FK OFF antes de transacción, check dentro
y FK ON en finally. Desde v1–v4 se aplican los pasos previos y estructura actual.

Standalone: affects validada en memoria, delivery_status=not_required. Sin
event_refs ni servicios remotos. Trazabilidad inmutable de las tablas nuevas a través
de issuance_id → events y relaciones de pertenencia; sin campos mutables de edición.

## Código y documento

Nuevas emisiones: exactamente 12 dígitos decimales de Random.secure (primero 1–9),
sin prefijos, secuencia ni información personal. Folio visible igual al código;
UUID interno independiente. El folio ahora contiene la misma credencial que las
barras: no guardarlo en logs. El espacio de códigos es de 900.000.000.000 valores
(aprox. 39,7 bits); ya no son 128 bits. UNIQUE de token/folio aborta cualquier
colisión con rollback completo, sin cambiar identidades de un intento retenido.
`coupons_issued` v2/v3 exige este formato y coincidencia del folio. Decoder histórico v1
conserva `CPN1:` + 32 hexadecimales y folios C-UUID: carga/reaplicación/reimpresión
no los sustituyen. Los códigos cortos no requirieron migrar v5; el negocio congelado posterior sí usa v6.
Code 128 vectorial, ancho completo, barras 44 pt y zonas blancas laterales.
El código identifica; el futuro canje consultará la base.
Copias físicas comparten identidad y no se distingue un supuesto papel original.

Carta/A4 con margen 12 mm y altura mínima de tarjeta 74 mm; aproximadamente 2–3 por
hoja, dos en la muestra completa. Tarjetas inseparables, sin cortar condiciones. Texto largo usa más espacio;
se rechaza una tarjeta mayor que la hoja antes de permitir emisión. Se comprueba
cobertura de glifos para impedir sustitución silenciosa de caracteres de la promesa.
La vista previa contiene igual número de cupones, con códigos numéricos de doce
posiciones y seis ceros iniciales reservados: no coinciden con el formato real
y el contrato los rechaza. Conserva las leyendas de muestra sin valor.

PDF reproducible en contenido/orden desde toda la emisión, posiciones, papel y
plantilla persistida (coupon-v1 o coupon-commercial-v1). No se promete igualdad binaria (metadatos de creación pueden
cambiar). print_jobs/items, selección parcial y auditoría de reimpresión son futuros.

Noto Sans regular/bold incluidos con OFL en assets/fonts; PDF.js 3.11.174 y licencia
Apache-2.0 incluidos en web/pdfjs y docs/licenses. printing usa dartPdfJsBaseUrl local.
No se descargan fuentes ni visor desde un CDN al usar la pantalla. Fuentes obtenidas
del repositorio oficial notofonts/noto-fonts; PDF.js de pdfjs-dist@3.11.174.

Dependencias: pdf 3.12.0, printing 5.14.3, timezone 0.11.2. image 4.5.4 fijado para
compatibilidad con archive <4.1 exigido por pdf 3.12; image 4.11 intentaba llamar
ZLibDecoder.decodeLazy, ausente en archive 4.0.9. No se actualizó el SDK del proyecto.
La compilación web JavaScript funciona; el dry-run Wasm avisa sobre dos comprobaciones
numéricas de image 4.5.4. No se declara soporte Wasm.

## Verificación reproducible

```sh
dart run build_runner build
dart run drift_dev schema dump lib/data/local/drift/app_database.dart drift_schemas/
dart run drift_dev schema generate drift_schemas/ test/generated/
flutter analyze
flutter test
flutter test integration_test/coupons_flow_test.dart -d "iPhone 17"
flutter build web
dart run tool/coupon_pdf_fixture.dart
uv run --with pillow --with zxing-cpp --with pymupdf python tool/verify_coupon_pdf.py
pdftoppm -png output/pdf/cupones-muestra-letter.pdf /tmp/cuponera-letter
pdftoppm -png output/pdf/cupones-muestra-a4.pdf /tmp/cuponera-a4
```

Fixtures PDF **solo muestras numéricas reservadas**, sin abrir bases. El verificador comprueba cuatro páginas
por papel, tarjetas completas [2,2,2,1] y los datos del negocio, textos dentro de márgenes y 7/7 Code 128
únicos decodificables en cada documento a 300 dpi. Complementar con inspección
visual; esto no sustituye impresora/lector físicos.

Pruebas cubren matriz, negativos/fracciones/vacío, vigencia de un día/año/DST,
relojes con microsegundos, doble envío, rollback del segundo lote, colisión, igualdad
canónica/idempotencia/reapertura, catálogos modificados, snapshots, migraciones,
PDF fallido/regeneración, textos imposibles de imprimir y respuesta perdida tras
commit. Integración iOS usa base sintética temporal: configuración por UI, preview
nativa, emisión, raster PDF, cierre/reapertura y mismas identidades/cantidades.

## Diseño Comercial implementado

Nombre y descripción opcional arriba; promoción/beneficio destacado en verde
oscuro; dirección, horario y teléfono opcionales a la derecha; franja tenue con
vigencia, distribuidor, barras negras sobre blanco y código de doce posiciones.
Condiciones completas y uso único al pie; omite opcionales ausentes. Carta/A4,
márgenes de 12 mm y tarjetas inseparables.

Perfil guardado obligatorio para nuevas muestras/emisiones. Configuración permite
abrir Datos del negocio y observa su revisión; cambiarla invalida la vista previa,
incluso durante la confirmación. El handler coteja evento fuente y los cinco valores
dentro del commit junto con los catálogos. Conflicto conocido exige revisión nueva;
error incierto conserva el intento.

Contrato v3 añade business por lote: event_id, name, description, address,
opening_hours, phone. Snapshot común a todos los lotes; valores normalizados,
opcionales NULL y claves exactas. Plantilla coupon-commercial-v1 requiere negocio;
históricos v1/v2 conservan coupon-v1 y no llevan snapshot. Reimprimir usa
únicamente valores persistidos y nunca lee el perfil mutable. Ahorro de tinta
permanece propuesta, sin selector de plantilla ni implementación.

## Límites

Escaneo/canje, entrega explícita, cancelación y datos personales del cliente no se
implementan. No hay exclusión entre bases offline independientes; resolver autoridad
antes de habilitar canjes. Prueba física al 100 % con impresora/lector pendiente.
No se verifican Android, Windows/macOS ni diálogos reales de imprimir/compartir en
este incremento. El mínimo macOS 10.15 preexistente no se cambió. Web compilada;
no se declara ensayo interactivo web ni funcionamiento offline inicial del shell.
