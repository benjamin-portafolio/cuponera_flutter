import 'business_event.dart';
import 'handlers/distributor_event_handler.dart';

class EventProcessor {
  EventProcessor(this.distributors);
  final DistributorEventHandler distributors;
  Future<void> apply(BusinessEvent event) => distributors.apply(event);
}
