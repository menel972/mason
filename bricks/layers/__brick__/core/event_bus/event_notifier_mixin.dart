import '../service_locator/service_locator.dart';
import 'event_notifier.dart';
import 'local_event.dart';

mixin EventNotifierMixin<T extends LocalEvent> {
  EventNotifier get _notifier => ServiceLocator().get<EventNotifier>();

  void notify(T event) => _notifier.notify(event);
}
