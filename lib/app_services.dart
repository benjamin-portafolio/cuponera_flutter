import 'application/commands/promotions/promotion_command_service.dart';
import 'application/events/handlers/promotion_event_handler.dart';
import 'data/local/drift/drift_promotion_projection_store.dart';
import 'data/repositories/drift_promotion_repository.dart';
import 'domain/promotions/promotion_repository.dart';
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
  AppServices({
    required this.distributors,
    required this.commands,
    required this.promotions,
    required this.promotionCommands,
  });
  final PromotionRepository promotions;
  final PromotionCommandService promotionCommands;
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
    final promotionProjection = DriftPromotionProjectionStore(db);
    final events = DriftLocalEventStore(
      db,
      EventProcessor(
        DistributorEventHandler(projection),
        promotions: PromotionEventHandler(promotionProjection),
      ),
    );
    return AppServices(
      distributors: DriftDistributorRepository(db),
      promotions: DriftPromotionRepository(db),
      promotionCommands: PromotionCommandService(
        events: events,
        projection: promotionProjection,
        context: context,
      ),
      commands: DistributorCommandService(
        events: events,
        projection: projection,
        context: context,
      ),
    );
  }
}
