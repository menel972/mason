import 'dart:async';

import '../service_locator/service_locator.dart';
import 'local_event.dart';

class EventNotifier {
  late final StreamController<LocalEvent> _notifierController;

  Stream<LocalEvent> get eventBus => _notifierController.stream;

  Future<EventNotifier> init() async {
    _notifierController = StreamController<LocalEvent>.broadcast();

    ServiceLocator().registerService<EventNotifier>(this);
    return this;
  }

  void notify(LocalEvent event) {
    _notifierController.add(event);

    print('🔔 Event: ${event.runtimeType}');
  }
}
