import 'promotion.dart';

abstract interface class PromotionRepository {
  Stream<List<Promotion>> watchActive();
}
