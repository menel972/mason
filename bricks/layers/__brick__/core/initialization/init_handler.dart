import '../event_bus/event_notifier.dart';
import '../router/navigator.dart';
import '../router/router.dart';

class InitHandler {
  static final InitHandler _instance = InitHandler._();

  factory InitHandler() => _instance;

  InitHandler._();

  Future<EventNotifier> initEventNotifier() async {
    return await EventNotifier()
      ..init();
  }

  Future<AppNavigator> initAppNavigator() async {
    return await AppNavigator()
      ..init(AppRouter());
  }
}
