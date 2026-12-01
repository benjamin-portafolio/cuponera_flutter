# Distribuidores — primer módulo local

Implementado el 2026-12-01. El concepto anterior propuesto `stores/tiendas`
se llama ahora `distributor`, con tabla `distributors`. Incluye personas y
comercios que reciben cupones para repartir. No es el lugar de canje. Un lote
futuro usará `coupon_batches.distributor_id → distributors.id` y un snapshot
del nombre. No había stores instalado ni historia que migrar; no se conserva
la clave corta propuesta.

## Datos y comandos

Nombre es el único dato obligatorio, trim y no vacío. Dirección, teléfono,
contacto y notas se recortan, con vacío a null. El teléfono es texto. Nombres
repetidos son válidos; la UI avisa de coincidencias entre activos.

`CreateDistributorCommand`, `UpdateDistributorCommand` y
`DeactivateDistributorCommand` usan un ID/fecha de intención estable en cada
formulario/confirmación. Alta genera UUID/fechas/active=true. La edición lleva
la entidad revisada, conserva identidad/alta y permite retirar opcionales.
La baja coteja la misma base y pone active=false, conservando fila e historia.
No existe reactivación ni modificación de cupones en este incremento.

CommandService ejecuta la intención en una transacción del LocalEventStore.
Primero recupera un evento idéntico ya aplicado; después revalida la base
(version, last_event_id y snapshot). Una edición sin cambios valida la base
pero no emite evento. El handler vuelve a cotejarla dentro de la transacción.

## Contratos v1

Todos usan aggregate_type `distributor` y payload_version 1:

| Tipo | Base | Payload |
|---|---|---|
| distributor_created | 0 | name, address, phone, contact_name, notes |
| distributor_updated | versión revisada | base_event_id, before y after (cinco campos) |
| distributor_deactivated | versión revisada | base_event_id, before (cinco campos) |

LocalEventStore valida la referencia affects en memoria; no existe event_refs.
Guarda evento applying, ejecuta EventProcessor/handler/puerto y marca applied
antes de confirmar la transacción. Delivery es siempre not_required. Un fallo
revierte evento y proyección. No hay servicios remotos.

El sobre completo se compara en JSON canónico, incluidas identidad, contexto,
fecha, versión y payload. Repetir event_id idéntico devuelve la confirmación;
contenido diferente lanza OperationIdentityConflict, sin alterar historia.
La consulta de historia aplicada hace idempotentes los handlers incluso ante
replay de un alta antigua después de una baja. No hay herramienta de
reconstrucción ni sincronización implementada.

## Esquema y apertura

Schema/user_version **1**, tres tablas: local_installations (una fila de
instalación y atribución local), events (historia) y distributors (proyección).
Exportación sin datos en `drift_schemas/drift_schema_v1.json`. Fechas INTEGER
UTC en milisegundos. FK habilitadas/verificadas en apertura. Claves de evento
y UNIQUE(device_id, local_sequence) protegen identidad/orden; no hay unicidad
por nombre o teléfono. Atribución `local:<device UUID>` no autentica humanos.

Solo se crea sobre base vacía. Una base v0 con tablas desconocidas o una
versión no soportada se rechaza conservándola; no hay reset/downgrade.
Cambios futuros requieren nueva versión, migración y pruebas de conservación.
El modelo futuro de 13 tablas no está instalado.

## Evidencia del 2026-12-01

- Generación Drift/exportación v1 y flutter analyze correctos.
- 24 pruebas: 15 de dominio/contratos/SQLite y 9 de widgets. Incluyen rollback
  después de escribir proyección, concurrencia, reintentos con acuse perdido,
  contenido diferente con mismo ID, cancelaciones y progreso/bloqueo de envíos.
- 1 integración iOS en iPhone 17/iOS 26.5: alta UI, cerrar/reabrir archivo SQLite,
  conservar registro/contexto, editar y vaciar teléfono, cancelar/confirmar baja.
  Usa y elimina una base temporal exclusiva; no toca cuponera.sqlite.
- Build web y APK Android debug correctos.
- Navegador local: nombre requerido, alta, recarga con datos conservados,
  edición/vaciado, cancelar/confirmar baja y listado vacío final.
- App principal iOS dirigida a iPhone 17 compila, conecta al Dart VM Service y
  crea/abre cuponera.sqlite v1 con las tres tablas. Flutter run imprime el aviso
  `Target native_assets required define SdkRoot but it was not provided`; no
  impidió la apertura verificada ni la prueba de integración.

El build genérico `flutter build ios --simulator --debug` falla en empaquetado
Flutter al comprobar la cadena de arquitecturas `arm64 x86_64`, pese a que
lipo informa ambas. La ejecución dirigida y el test iOS sí pasan. macOS falla
por mínimo existente 10.15 frente a Xcode local que soporta >=12. Se documentan
los fallos sin cambiar ARCHS ni el mínimo macOS. Los nuevos Pods iOS usan el
mínimo 15 que Runner ya tenía. Se preservaron README y cambios iOS anteriores.

Pendientes: ejecutar este módulo en Android, hardware físico/distribución,
Linux/Windows, macOS, varias pestañas/navegadores y respaldo/restauración.
Cupones, canje, PDF, escaneo y autoridad común siguen fuera de este módulo.
No se promete exclusión global entre bases independientes. Ver la bóveda
Cuponera/analisis para ADR-0005, aceptación D01–D15 y continuidad.
