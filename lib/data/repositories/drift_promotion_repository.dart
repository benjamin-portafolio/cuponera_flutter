import 'package:drift/drift.dart';
import '../../domain/promotions/promotion.dart' as domain;
import '../../domain/promotions/promotion_repository.dart';
import '../local/drift/app_database.dart';
import '../local/drift/drift_promotion_projection_store.dart';

class DriftPromotionRepository implements PromotionRepository {
  DriftPromotionRepository(this.db);
  final AppDatabase db;
  @override
  Stream<List<domain.Promotion>> watchActive() =>
      (db.select(db.campaigns).join([
              innerJoin(
                db.benefits,
                db.benefits.benefitId.equalsExp(db.campaigns.benefitId),
              ),
            ])
            ..where(db.campaigns.active.equals(true))
            ..orderBy([
              OrderingTerm.asc(db.campaigns.name),
              OrderingTerm.asc(db.campaigns.campaignId),
            ]))
          .watch()
          .map(
            (rows) => rows
                .map(
                  (r) => promotionFromRows(
                    r.readTable(db.campaigns),
                    r.readTable(db.benefits),
                  ),
                )
                .toList(growable: false),
          );
}
