import 'package:uuid/uuid.dart';
import 'application/commands/distributors/distributor_command_service.dart';
import 'application/commands/local_command_context.dart';
import 'application/events/event_processor.dart';
import 'application/events/handlers/distributor_event_handler.dart';
import 'data/local/drift/app_database.dart';
import 'data/local/drift/drift_distributor_projection_store.dart';
import 'data/local/drift/drift_local_event_store.dart';
import 'data/repositories/drift_distributor_repository.dart';
import 'domain/distributors/distributor_repository.dart';

class AppServices {
  AppServices({required this.distributors, required this.commands});
  final DistributorRepository distributors;
  final DistributorCommandService commands;

  static Future<AppServices> open(AppDatabase db) async {
    final context = await db.transaction(() async {
      var installation = await db
          .select(db.localInstallations)
          .getSingleOrNull();
      if (installation == null) {
        final deviceId = const Uuid().v4();
        await db
            .into(db.localInstallations)
            .insert(
              LocalInstallationsCompanion.insert(
                id: 'local',
                deviceId: deviceId,
                operatorId: 'local:$deviceId',
                createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
              ),
            );
        installation = await db.select(db.localInstallations).getSingle();
      }
      return LocalCommandContext(
        deviceId: installation.deviceId,
        operatorId: installation.operatorId,
      );
    });
    final projection = DriftDistributorProjectionStore(db);
    final events = DriftLocalEventStore(
      db,
      EventProcessor(DistributorEventHandler(projection)),
    );
    return AppServices(
      distributors: DriftDistributorRepository(db),
      commands: DistributorCommandService(
        events: events,
        projection: projection,
        context: context,
      ),
    );
  }
}
