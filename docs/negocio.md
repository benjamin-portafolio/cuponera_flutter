# Datos del negocio

## Enlace de Google Maps (2026-12-08)

Campo opcional **Enlace de Google Maps** dentro del formulario existente. Pegar la liga de Compartir, corta maps.app.goo.gl o completa Google Maps; admite también goo.gl/maps y dominios regionales de Maps. Validación local, sin conexión. Se recortan extremos; se conserva el resto exacto (mayúsculas, escapes, parámetros y fragmento). Vacío elimina la liga. Persistencia SQLite al guardar, editar y reabrir.

Esquema v10: google_maps_url TEXT NULL en business_profile; business_google_maps_url_snapshot TEXT NULL en coupon_batches. Nuevos eventos de perfil v2 con lectura v1; emisión con enlace v5, sin enlace conserva v3/v4. Migración conservadora desde v1–v9; datos anteriores NULL.

PDF: reutiliza BarcodeWidget de pdf para QR negro/blanco con margen y etiqueta Ubicación. El contenido es exactamente la liga del lote, sin ruta de Cuponera. Las emisiones existentes no incorporan cambios posteriores del perfil. Sin liga no hay QR ni etiqueta. No cambia canje/Code 128 ni incorpora imágenes o pantallas. La apertura en app nativa depende del teléfono; en su ausencia Google Maps puede abrir en navegador.

Verificación: `flutter test`, integración `business_profile_flow_test.dart`, `dart run tool/coupon_pdf_fixture.dart` y verificador ZXing de PDF. Prueba física con cámara pendiente; la decodificación digital no la sustituye. Los apartados siguientes describen el incremento original del perfil.

Menú → Datos del negocio: alta inicial y edición del perfil único de la base.
Nombre obligatorio, descripción/dirección/horario/teléfono opcionales.
Trim; vacío opcional a NULL; horario libre multilínea; teléfono textual.
Guardar sin cambios no crea eventos. Recargar requiere confirmar el descarte.

Desde esquema v5 (conservado en v6): business_profile, singleton CHECK(id='main') y PK, campos name,
description, address, opening_hours, phone, version>0, created_at/updated_at
UTC ms y created_event_id/last_event_id FK a events. Sin datos predeterminados.
v4→v5 solo crea esta tabla; v1/v2/v3 conservan las transformaciones previas y
la añaden. Las exportaciones históricas permanecen intactas.

Dominio en lib/domain/business, comandos en application/commands/business,
payloads tipados business_profile_created/updated v1 y handler/proyección
idempotentes. Evento y fila atómicos, conflictos de revisión y colisiones de
identidad rechazados. Reintento histórico no revierte ediciones posteriores.
Standalone: not_required, affects en memoria; sin event_refs ni red.

Un fallo conserva el comando completo y bloquea los campos para reintentar
sin cambiar la intención. Recargar permite revisar datos persistidos; conflictos
exigen recargar. El guardado se comunica tras commit y lectura del perfil.

El PDF Comercial ya imprime los cinco datos desde snapshots por lote. Nuevas
emisiones requieren perfil guardado y validan su revisión dentro de la transacción;
editarlo invalida la vista previa. coupons_issued v3 y coupon-commercial-v1
congelan los valores; los históricos v1/v2 conservan coupon-v1 sin rellenarse
con el perfil actual. Esquema v6 amplía cabeceras con seis columnas y migra desde
v1–v5 conservando datos. Ver también ADR-0013 y docs/cupones.md.

Pruebas: business_profile_persistence_test.dart, business_profile_migration_test.dart,
business_profile_ui_test.dart e integration_test/business_profile_flow_test.dart.
Las migraciones se ensayan con bases sintéticas; no se modifica una base operativa
desde las pruebas. Ver ADR-0011 y la bitácora en la bóveda analisis.
