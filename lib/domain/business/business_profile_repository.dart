import 'business_profile.dart';

abstract interface class BusinessProfileRepository {
  Stream<BusinessProfile?> watch();
}
