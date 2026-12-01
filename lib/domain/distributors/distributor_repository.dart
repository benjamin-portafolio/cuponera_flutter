import 'distributor.dart';

abstract interface class DistributorRepository {
  Stream<List<Distributor>> watchActive();
}
