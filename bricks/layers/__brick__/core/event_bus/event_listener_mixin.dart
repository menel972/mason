import 'dart:async';

import '../service_locator/service_locator.dart';
import 'event_notifier.dart';
import 'local_event.dart';

mixin EventListener {
  late final StreamSubscription _subscription;

  void listen() {
    _subscription = ServiceLocator().get<EventNotifier>().eventBus.listen(
      onEvent,
    );
  }

  void onEvent(LocalEvent event);

  Future<void> cancelListener() async => await _subscription.cancel();
}
