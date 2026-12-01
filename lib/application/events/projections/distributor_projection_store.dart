import '../../../domain/distributors/distributor.dart';
import '../business_event.dart';

abstract interface class DistributorProjectionStore {
  Future<Distributor?> findById(String id);

  /// Checks immutable history, so old replays cannot resurrect inactive records.
  Future<bool> alreadyApplied(BusinessEvent event);
  Future<void> insert(Distributor distributor);
  Future<void> update(Distributor distributor);
}
