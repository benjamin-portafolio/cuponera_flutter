import 'business_event.dart';

abstract interface class LocalEventStore {
  Future<T> atomic<T>(Future<T> Function() action);
  Future<void> appendAndApply(
    BusinessEvent event, {
    required List<LocalEventRef> refs,
  });
}
