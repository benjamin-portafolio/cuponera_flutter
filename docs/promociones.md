# Promociones

Acceso: menú → Promociones. Listado activo observable, carga/vacío/error y
reintento, alta, edición y baja lógica confirmada con nombre. Mismo patrón visual
y de navegación que Distribuidores. Configuración continúa vacía.

## Decisiones

- Formulario único sobre campaigns y benefits. Nombre/beneficio requeridos,
  trim; descripción y condiciones opcionales, trim/vacío `''` (NOT NULL).
  IDs/actividad/versiones/auditoría automáticos. Nombres repetidos permitidos.
- Un beneficio privado por promoción, UUID estable y campaigns.benefit_id
  UNIQUE. No se deduplica por nombre. Una edición solo modifica ese beneficio;
  baja desactiva ambos sin borrar referencias. Ambas filas comparten revisión.
- Sin fechas ni zona de vigencia en Promociones. La vigencia será exclusiva de
  cada lote, común a todos sus cupones independientemente de la promoción.
- Se conservan textos internos y saltos de línea. No hay reglas calculadas de
  compra, porcentajes/importes ni reactivación. Un cupón emitido futuro debe
  usar snapshots; no se han implementado sus recorridos/tablas.

## Contratos y persistencia

UI → PromotionCommandService → LocalEventStore → EventProcessor →
PromotionEventHandler → PromotionProjectionStore → Drift/repositorio observable.
Dominio independiente de Flutter/Drift, sin escrituras Drift en UI.

Agregado campaign, nuevos payload_version=2:

| Evento | Contenido |
|---|---|
| campaign_created | benefit_id, fields |
| campaign_updated | benefit_id, base_event_id, before, after |
| campaign_deactivated | benefit_id, base_event_id, before |

fields/before/after contienen solo name, benefit_name, benefit_description y
terms. El decoder v1 valida sus antiguas fechas y las descarta al proyectar;
los payloads históricos se conservan íntegros. Ediciones históricas solo de
fechas conservan su revisión durante reconstrucción. No se emiten benefit_*
separados: pertenecen a la misma operación. Parsers estrictos por claves/tipos.

Una transacción confirma evento y ambas proyecciones. Fallos revierten todo;
se cotejan versión/snapshot/base_event_id antes de modificar; no-op revalida sin
emitir. IDs/fecha de operación estables para reintentos en formulario/diálogo.
Un commit sin acuse se recupera por sobre canónico completo; contenido distinto
con igual ID es conflicto. Reaplicar alta/edición histórica no reactiva una baja.
not_required, affects en memoria, sin event_refs ni transporte remoto.

Esquema v3 de cinco tablas. v1→v3 añade benefits/campaigns sin fechas;
v2→v3 reconstruye únicamente campaigns sin default_valid_from ni
default_expires_at, conservando el resto de sus valores. Transacción y FK;
fallos revierten esquema y datos. No reescribe eventos ni genera fechas
artificiales. Exportaciones sin datos v1/v2/v3 y helpers test/generated.
No se abre ni se borra una base operativa en las pruebas.

## Verificación

Resultados finales de esta entrega se registran en la bóveda:
`09 - Bitacora/2026-12-02 Vigencia exclusiva por lote.md`.
Pruebas: promotion_persistence_test.dart, promotion_migration_test.dart, promotion_validity_migration_test.dart,
promotions_ui_test.dart y regresión completa de Distribuidores. Integración nativa
usa bases temporales separadas de cuponera.sqlite. No equivale a verificar
cupones históricos, dispositivos físicos o sincronización entre bases offline.

La decisión ADR-0009 y el esquema real v3 de la bóveda detallan alcance y límites.
