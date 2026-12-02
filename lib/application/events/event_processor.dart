import 'business_event.dart';
import 'handlers/distributor_event_handler.dart';
import 'handlers/promotion_event_handler.dart';

class EventProcessor {
  EventProcessor(this.distributors, {this.promotions});
  final DistributorEventHandler distributors;
  final PromotionEventHandler? promotions;
  Future<void> apply(BusinessEvent event) {
    switch (event.aggregateType) {
      case 'distributor':
        return distributors.apply(event);
      case 'campaign':
        final handler = promotions;
        if (handler != null) return handler.apply(event);
    }
    throw const FormatException('Agregado no soportado.');
  }
}
