# Consulta de cupones

Menú → **Cupones** abre una consulta de la base local. Buscar acepta folio,
código actual o histórico, beneficio, promoción, distribuidor, ID de lote y
nombre/referencia de emisión. La búsqueda es literal e ignora mayúsculas y
acentos españoles; no se registra ni transforma la identidad de los cupones.

**Filtros** muestra distribuidores/promociones emitidos, incluidos registros
retirados de sus catálogos, y fechas de emisión desde/hasta (`dd/mm/aaaa` o
calendario). Las fechas son inclusivas en America/Mexico_City y filtran emisión,
no actividad de canje. Los nombres de las opciones corresponden al snapshot más
reciente por identidad; las filas muestran siempre su propio snapshot histórico.
Registros distintos con igual nombre se distinguen en el selector.

Emitidos, Disponibles y Canjeados resumen la misma selección de búsqueda,
distribuidor, promoción y fechas. Vencidos y Aún no vigentes aparecen debajo.
Las etiquetas de estado filtran las filas, conservando ese resumen de todos
los estados. El listado ordena por folio, con páginas de hasta veinte cupones.

- Canjeado tiene un canje confirmado y permanece así después de vencer el lote.
- Aún no vigente: sin canje, antes de `valid_from`.
- Vencido: sin canje, desde `expires_at` (límite exclusivo del día final impreso).
- Disponible: sin canje, `valid_from <= consulta < expires_at`; no exige entrega.

Tocar una fila abre beneficio, descripción, condiciones, distribuidor al emitir,
emisión, lote, vigencia e historial de emisión/canje. Volver conserva búsqueda,
filtros y página. **Consultar no consume** ni reimprime ni modifica cupones.
El canje continúa desde Inicio y su confirmación transaccional existente.

La lectura reacciona a cambios confirmados de emisión/canje y a los límites de
vigencia. Revisa el reloj como máximo cada treinta segundos, se reinicia al
retornar desde segundo plano y al volver a seleccionar la pantalla. Las
suscripciones de la lista se suspenden al cambiar de destino del menú.
Carga, vacío, cero resultados y fallo con Reintentar tienen presentación propia.
Fechas inválidas impiden ejecutar la consulta hasta corregirlas.

Puerto de dominio `CouponBrowserRepository`, adaptador
`DriftCouponBrowserRepository`, presentación `presentation/coupons/`. Conteos,
selección paginada y opciones se leen en una transacción, con un mismo corte.
Filtros SQL parametrizados sobre snapshots, sin cargar todos los cupones para
filtrar en memoria. Se detecta discrepancia entre estado redeemed y registro
de canje, sin ocultarla como disponibilidad. La UI no accede directamente a Drift.

Se conserva v7 de diez tablas, sin migración ni eventos nuevos, sin escritura
en la consulta, sin sincronización y sin exclusión entre bases offline. No hay
estadísticas de entrega, clientes, ventas ni utilidad en esta pantalla.
