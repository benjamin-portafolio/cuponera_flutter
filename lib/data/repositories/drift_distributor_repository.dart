import 'package:drift/drift.dart';
import '../../domain/distributors/distributor.dart' as domain;
import '../../domain/distributors/distributor_repository.dart';
import '../local/drift/app_database.dart';
import '../local/drift/drift_distributor_projection_store.dart';

class DriftDistributorRepository implements DistributorRepository {
  DriftDistributorRepository(this.db);
  final AppDatabase db;
  @override
  Stream<List<domain.Distributor>> watchActive() =>
      (db.select(db.distributors)
            ..where((t) => t.active.equals(true))
            ..orderBy([
              (t) => OrderingTerm.asc(t.name),
              (t) => OrderingTerm.asc(t.id),
            ]))
          .watch()
          .map((rows) => rows.map(distributorFromRow).toList(growable: false));
}
