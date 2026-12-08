# Plantillas doblables

Configuración de cupones ofrece Taquería (inicial, cuatro por Carta/A4), Clásica
y Contemporánea (dos). Taquería: pieza de 190 × 60 mm, dos caras de 95 × 60 mm.
Las otras dos: 190 × 120 mm, caras de 95 × 120 mm. Una cara de impresión al 100 %;
recortar contorno discontinuo y doblar por el centro hacia atrás, dejando las
caras impresas al exterior. No cortar el centro. Última hoja parcial conservada.

El PDF usa datos dinámicos desde snapshots de negocio, promoción y distribuidor;
no hay nombre ni menú fijos. Opcionales vacíos se omiten. Contenido medido antes
de pintar; si el frente/reverso no admite textos completos se lanza
CouponPdfLayoutException y la vista previa no habilita emisión. No se truncan
condiciones ni se reduce automáticamente la fuente para forzar cuatro por hoja. Cambiar plantilla
invalida la revisión y mantiene identidad estable durante el reintento.

Cada lote persiste una de estas versiones:

| Versión | Contrato de evento |
|---|---|
| coupon-taqueria-folded-v2 (cuatro por hoja; inicial) | coupons_issued v4 |
| coupon-taqueria-folded-v1 (histórica; tres por hoja) | coupons_issued v4 |
| coupon-classic-folded-v1 | coupons_issued v4 |
| coupon-contemporary-folded-v1 | coupons_issued v4 |
| coupon-commercial-v1 (compatibilidad) | coupons_issued v3 |
| coupon-v1 (historia) | coupons_issued v1/v2 |

La UI ofrece solo las tres versiones actuales; Taquería v1 queda disponible para
lectura/reimpresión histórica de 190 × 80 mm. Taquería v2 usa 3 mm entre piezas,
3 mm de padding interior y barras de 26 pt de alto con quiet zones conservadas.

v4 conserva las claves de v3, con snapshot de negocio obligatorio común a todos
los lotes; distingue las plantillas doblables. Cruces entre versiones/plantillas
se rechazan. Reimpresión lee plantilla persistida, sin cambiar códigos ni consultar
el perfil actual para reemplazar snapshots.

SQLite/Drift v9 mantiene diez tablas. Solo amplía CHECK de template_version y su
coherencia con el snapshot en coupon_batches. Migración v8→v9 reconstruye esa
tabla y preserva todas sus columnas/filas, FK, cupones y canjes; FK OFF antes de
transacción, foreign_key_check dentro y FK ON al terminar. Conserva migraciones
v1–v8, exportaciones previas y rollback ante corrupción. No hay nuevas identidades,
eventos de impresión, entrega ni sincronización. Standalone not_required y affects
validado en memoria, sin event_refs.

Márgenes de diseños doblables: vertical 12 mm; horizontal centrado para ancho
190 mm (Carta 12.95 mm, A4 10 mm). Guías sin interferir con texto/barras. Negro
sobre blanco y 12 pt de espacio lateral reservado en el bloque de barras.

Muestras sintéticas: `dart run tool/coupon_pdf_fixture.dart`. Verificación digital:
`uv run --with pillow --with zxing-cpp --with pymupdf python tool/verify_coupon_pdf.py`.
No usa bases operativas ni códigos canjeables. Lectura/impresión físicas pendientes.
