import 'package:drift/drift.dart';
import '../../../application/events/business_event.dart';
import '../../../application/events/projections/promotion_projection_store.dart';
import '../../../domain/promotions/promotion.dart' as domain;
import 'app_database.dart';
import 'drift_event_history.dart';

class DriftPromotionProjectionStore implements PromotionProjectionStore {
  DriftPromotionProjectionStore(this.db);
  final AppDatabase db;
  @override
  Future<domain.Promotion?> findById(String id) async {
    final query = db.select(db.campaigns).join([
      innerJoin(
        db.benefits,
        db.benefits.benefitId.equalsExp(db.campaigns.benefitId),
      ),
    ])..where(db.campaigns.campaignId.equals(id));
    final row = await query.getSingleOrNull();
    return row == null
        ? null
        : promotionFromRows(
            row.readTable(db.campaigns),
            row.readTable(db.benefits),
          );
  }

  @override
  Future<bool> alreadyApplied(BusinessEvent event) =>
      DriftEventHistory(db).alreadyApplied(event);
  @override
  Future<void> insert(domain.Promotion value) async {
    await db.into(db.benefits).insert(_benefit(value));
    await db.into(db.campaigns).insert(_campaign(value));
  }

  @override
  Future<void> update(domain.Promotion value) async {
    final count =
        await (db.update(db.campaigns)..where(
              (t) =>
                  t.campaignId.equals(value.id) &
                  t.benefitId.equals(value.benefitId) &
                  t.version.equals(value.version - 1) &
                  t.active.equals(true),
            ))
            .write(_campaign(value));
    if (count != 1) throw const domain.PromotionConflict();
    final benefits =
        await (db.update(db.benefits)..where(
              (t) =>
                  t.benefitId.equals(value.benefitId) &
                  t.version.equals(value.version - 1) &
                  t.active.equals(true),
            ))
            .write(_benefit(value));
    if (benefits != 1) throw const domain.PromotionConflict();
  }

  BenefitsCompanion _benefit(domain.Promotion p) => BenefitsCompanion.insert(
    benefitId: p.benefitId,
    name: p.fields.benefitName,
    description: p.fields.benefitDescription,
    active: p.active,
    version: p.version,
    createdAt: p.createdAt.millisecondsSinceEpoch,
    updatedAt: p.updatedAt.millisecondsSinceEpoch,
    createdEventId: p.createdEventId,
    lastEventId: p.lastEventId,
  );
  CampaignsCompanion _campaign(domain.Promotion p) => CampaignsCompanion.insert(
    campaignId: p.id,
    benefitId: p.benefitId,
    name: p.fields.name,
    terms: p.fields.terms,
    active: p.active,
    version: p.version,
    createdAt: p.createdAt.millisecondsSinceEpoch,
    updatedAt: p.updatedAt.millisecondsSinceEpoch,
    createdEventId: p.createdEventId,
    lastEventId: p.lastEventId,
  );
}

domain.Promotion promotionFromRows(Campaign c, Benefit b) {
  // Both rows form one revision and are always changed in the same transaction.
  if (c.benefitId != b.benefitId ||
      c.active != b.active ||
      c.version != b.version ||
      c.createdEventId != b.createdEventId ||
      c.lastEventId != b.lastEventId ||
      c.createdAt != b.createdAt ||
      c.updatedAt != b.updatedAt) {
    throw StateError(
      'La promoción y su beneficio no corresponden a la misma revisión.',
    );
  }
  DateTime utc(int ms) => DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
  return domain.Promotion(
    id: c.campaignId,
    benefitId: b.benefitId,
    fields: domain.PromotionFields(
      name: c.name,
      benefitName: b.name,
      benefitDescription: b.description,
      terms: c.terms,
    ),
    active: c.active,
    version: c.version,
    createdAt: utc(c.createdAt),
    updatedAt: utc(c.updatedAt),
    createdEventId: c.createdEventId,
    lastEventId: c.lastEventId,
  );
}
