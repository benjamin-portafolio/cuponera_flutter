# Escaneo y canje local

Inicio muestra **Escanear cupón** y **Ingresar código manualmente**. La cámara
lee Code 128; al detectar un código se detiene antes de abrir la revisión. Se
muestran beneficio, promoción, descripción, condiciones, vigencia y distribuidor
congelados en la emisión. **Cancelar** vuelve sin consumir. **Confirmar canje**
registra el consumo y vuelve al inicio con aviso de éxito después del commit.
El menú incluye Inicio para regresar desde los catálogos.

Por decisión del usuario del 2026-12-03, **no se exige entrega del lote**. Un cupón
emitido y vigente puede canjearse aunque su lote siga prepared. Imprimir no
registra entrega. No se añaden acciones de entrega ni se cambia el PDF histórico.
Las condiciones textuales se revisan por el operador; no hay validación automática
de compra mínima, productos, importes u horarios comerciales.

## Rechazos y recuperación

Código malformado, muestra sin valor, cupón desconocido en esta base, aún no
vigente, vencido y ya canjeado tienen mensajes distintos. Ya canjeado muestra
fecha/hora en la zona del negocio. Escanear otro abre otra cámara; Volver regresa
al inicio. La muestra no se busca ni se persiste como cupón real.

La cámara tiene guía, linterna cuando el hardware la admite, cancelación y pausa
al pasar la app a segundo plano. Si falta permiso, explica cómo habilitarlo y
ofrece captura manual. Android/iOS/macOS incluyen declaración de cámara. Windows
y Linux ofrecen captura manual. Cámara web necesita HTTPS o localhost, permiso
del navegador y almacenamiento persistente del mismo origen.

La web fuerza ZXing-js 0.23.0 servido desde web/vendor/zxing (licencia Apache-2.0
incluida), sin cargar el lector desde CDN. Android conserva el lector ML Kit
empaquetado por defecto de mobile_scanner 7.5.0. No hay sincronización remota.
Documentación del adaptador: https://pub.dev/packages/mobile_scanner/versions/7.5.0

El parser acepta los doce dígitos actuales y CPN1 con 32 hexadecimales mayúsculos
históricos. El folio histórico C-UUID no autoriza el canje; su código de barras
completo sí. No se abre contenido como URL ni se escriben códigos en eventos de
canje o logs. Escanear/consultar/cancelar no crea eventos de canje.

## Integridad y esquema v7

`RedeemCouponCommand` retiene UUID de operación, cupón e instante de confirmación
original (persistido en UTC ms). `RedemptionCommandService` abre una transacción,
recupera primero un resultado ya aplicado con contenido idéntico y, si no existe,
carga el cupón y revalida con el reloj actual dentro de ella. El handler valida
también el instante del evento, estado y vigencia histórica. Un intento sin commit
no puede aprovechar una lectura anterior a la caducidad; un commit ya aplicado
sigue recuperable después de caducar. Distinto contenido con el mismo event_id
produce conflicto.

Evento `coupon_redeemed` v1, aggregate_type=coupon, aggregate_id=coupon_id,
base_version=0; payload tipado exacto `{coupon_id}`. Dispositivo/operador provienen
de LocalCommandContext y se conservan en el sobre. La proyección inserta
redemptions y cambia coupons.status de available a redeemed mediante actualización
condicional de una fila. Evento, canje y estado se confirman o revierten juntos.
El botón y la salida atrás se bloquean durante el guardado. Error incierto conserva
el intento y ofrece reintento; no se presenta éxito sin respuesta confirmada.

v7 contiene diez tablas: las nueve anteriores y redemptions. Sus columnas son
coupon_id PK/FK coupons (un uso), event_id UNIQUE/FK events y redeemed_at UTC ms.
Atribución por su evento, sin users/devices adicionales. coupons conserva todas
sus columnas y amplía CHECK de status a available/redeemed. La migración v6→v7
reconstruye solo coupons y añade redemptions vacío; conserva códigos, snapshots,
filas, instalación y secuencias. Desde v1–v5 integra los pasos previos. FK OFF antes
de transacción, foreign_key_check dentro y FK ON en finally; fallo revierte todo.
Exportaciones v1–v7 sin datos en drift_schemas y helpers en test/generated.

Standalone con delivery_status=not_required, affects validada en memoria, sin
event_refs ni transporte. No hay deshacer canje, cancelación de cupones, captura
de personas ni diagnóstico persistido de lecturas. Los rechazos no consumen.

## Validación y límites

Pruebas de parser, snapshots, concurrencia local, idempotencia, replay, fronteras
temporales, rollback, reapertura de archivo y migración conservadora. Widgets con
adaptador de cámara simulado verifican fotogramas repetidos, permisos, ciclo de
vida, captura manual, cancelación, éxito, doble envío y respuesta perdida.
Integración iOS usa SQLite sintética y captura manual: no acredita lectura física.

La garantía de un uso se limita a esta base operativa. Bases copiadas o equipos
offline independientes pueden aceptar el mismo cupón; no se implementa autoridad
compartida. Restaurar una copia anterior puede perder canjes y requiere
reconciliación. Papel, cámara e impresora físicos quedan por validar en el piloto.
