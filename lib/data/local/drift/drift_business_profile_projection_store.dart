import 'package:drift/drift.dart';
import '../../../application/events/business_event.dart';
import '../../../application/events/projections/business_profile_projection_store.dart';
import '../../../domain/business/business_profile.dart' as domain;
import 'app_database.dart';
import 'drift_event_history.dart';

class DriftBusinessProfileProjectionStore
    implements BusinessProfileProjectionStore {
  DriftBusinessProfileProjectionStore(this.db);
  final AppDatabase db;
  @override
  Future<domain.BusinessProfile?> find() async {
    final row = await db.select(db.businessProfiles).getSingleOrNull();
    return row == null ? null : businessProfileFromRow(row);
  }

  @override
  Future<bool> alreadyApplied(BusinessEvent event) =>
      DriftEventHistory(db).alreadyApplied(event);
  @override
  Future<void> insert(domain.BusinessProfile profile) =>
      db.into(db.businessProfiles).insert(_row(profile));
  @override
  Future<void> update(domain.BusinessProfile profile) async {
    final count =
        await (db.update(db.businessProfiles)..where(
              (t) =>
                  t.id.equals(domain.BusinessProfile.id) &
                  t.version.equals(profile.version - 1),
            ))
            .write(_row(profile));
    if (count != 1) throw const domain.BusinessProfileConflict();
  }

  BusinessProfilesCompanion _row(domain.BusinessProfile p) =>
      BusinessProfilesCompanion.insert(
        id: domain.BusinessProfile.id,
        name: p.fields.name,
        description: Value(p.fields.description),
        address: Value(p.fields.address),
        openingHours: Value(p.fields.openingHours),
        phone: Value(p.fields.phone),
        googleMapsUrl: Value(p.fields.googleMapsUrl),
        version: p.version,
        createdAt: p.createdAt.millisecondsSinceEpoch,
        updatedAt: p.updatedAt.millisecondsSinceEpoch,
        createdEventId: p.createdEventId,
        lastEventId: p.lastEventId,
      );
}

domain.BusinessProfile businessProfileFromRow(
  BusinessProfile row,
) => domain.BusinessProfile(
  fields: domain.BusinessFields(
    name: row.name,
    description: row.description,
    address: row.address,
    openingHours: row.openingHours,
    phone: row.phone,
    googleMapsUrl: row.googleMapsUrl,
  ),
  version: row.version,
  createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt, isUtc: true),
  updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt, isUtc: true),
  createdEventId: row.createdEventId,
  lastEventId: row.lastEventId,
);
