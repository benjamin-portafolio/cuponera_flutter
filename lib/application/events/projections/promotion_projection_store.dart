import '../../../domain/promotions/promotion.dart';
import '../business_event.dart';

abstract interface class PromotionProjectionStore {
  Future<Promotion?> findById(String id);

  /// Checks immutable history, so old replays cannot resurrect inactive records.
  Future<bool> alreadyApplied(BusinessEvent event);
  Future<void> insert(Promotion promotion);
  Future<void> update(Promotion promotion);
}
