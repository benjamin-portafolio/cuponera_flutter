import '../../../domain/business/business_profile.dart';
import '../business_event.dart';

abstract interface class BusinessProfileProjectionStore {
  Future<BusinessProfile?> find();
  Future<bool> alreadyApplied(BusinessEvent event);
  Future<void> insert(BusinessProfile profile);
  Future<void> update(BusinessProfile profile);
}
