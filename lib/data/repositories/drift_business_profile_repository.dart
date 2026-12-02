import '../../domain/business/business_profile.dart' as domain;
import '../../domain/business/business_profile_repository.dart';
import '../local/drift/app_database.dart';
import '../local/drift/drift_business_profile_projection_store.dart';

class DriftBusinessProfileRepository implements BusinessProfileRepository {
  DriftBusinessProfileRepository(this.db);
  final AppDatabase db;
  @override
  Stream<domain.BusinessProfile?> watch() => db
      .select(db.businessProfiles)
      .watchSingleOrNull()
      .map((row) => row == null ? null : businessProfileFromRow(row));
}
