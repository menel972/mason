import 'dart:collection';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._();

  factory ServiceLocator() => _instance;

  ServiceLocator._();

  final HashMap<Type, dynamic> _services = HashMap<Type, Object>();

  void registerService<T>(T service) {
    if (_services.containsKey(T)) {
      throw Exception('Service of type $T is already registered.');
    }
    _services[T] = service;
  }

  T get<T>() {
    if (!_services.containsKey(T)) {
      throw Exception('Service of type $T is not registered.');
    }
    return _services[T] as T;
  }

  bool isRegistered<T>() => _services.containsKey(T);
}
