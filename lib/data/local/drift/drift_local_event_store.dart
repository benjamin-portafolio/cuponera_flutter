import 'package:drift/drift.dart';
import '../../../application/events/business_event.dart';
import '../../../application/events/event_processor.dart';
import '../../../application/events/local_event_store.dart';
import 'app_database.dart';
import 'drift_distributor_projection_store.dart';

class DriftLocalEventStore implements LocalEventStore {
  DriftLocalEventStore(this.db, this.processor);
  final AppDatabase db;
  final EventProcessor processor;
  @override
  Future<T> atomic<T>(Future<T> Function() action) => db.transaction(action);
  @override
  Future<void> appendAndApply(
    BusinessEvent event, {
    required List<LocalEventRef> refs,
  }) => atomic(() async {
    if (refs.length != 1 ||
        refs.single.type != event.aggregateType ||
        refs.single.id != event.aggregateId ||
        event.eventId.trim().isEmpty ||
        event.aggregateId.trim().isEmpty) {
      throw ArgumentError('Se requiere la referencia affects del agregado.');
    }
    if (await DriftDistributorProjectionStore(db).alreadyApplied(event)) return;
    final installation = await db.select(db.localInstallations).getSingle();
    if (installation.deviceId != event.deviceId ||
        installation.operatorId != event.operatorId) {
      throw StateError('El contexto no corresponde a esta instalación.');
    }
    final maxSequence = db.events.localSequence.max();
    final query = db.selectOnly(db.events)..addColumns([maxSequence]);
    final sequence = (await query.getSingle()).read(maxSequence) ?? 0;
    await db
        .into(db.events)
        .insert(
          EventsCompanion.insert(
            eventId: event.eventId,
            aggregateType: event.aggregateType,
            aggregateId: event.aggregateId,
            eventType: event.eventType,
            payloadVersion: event.payloadVersion,
            payloadJson: canonicalJson(event.payload),
            deviceId: event.deviceId,
            operatorId: event.operatorId,
            localSequence: sequence + 1,
            createdAtLocal: event.occurredAt.millisecondsSinceEpoch,
            baseVersion: event.baseVersion,
            applicationStatus: 'applying',
            deliveryStatus: 'not_required',
          ),
        );
    await processor.apply(event);
    await (db.update(db.events)..where((t) => t.eventId.equals(event.eventId)))
        .write(const EventsCompanion(applicationStatus: Value('applied')));
  });
}
