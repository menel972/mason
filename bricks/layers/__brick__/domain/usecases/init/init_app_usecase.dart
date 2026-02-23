import '../../../core/initialization/init_handler.dart';

class InitAppUsecase {
  final InitHandler _initHandler = InitHandler();

  Future<void> invoke() async {
    // Ensure Flutter is initialized
    WidgetsFlutterBinding.ensureInitialized();

    await Future.wait(
      [
        _initHandler.initEventNotifier(),
        _initHandler.initAppNavigator(),
      ].map<Future<dynamic>>(
        (future) => future
            .then((value) {
              print('✅ ${value.runtimeType} initialized');
            })
            .onError((error, stackTrace) {
              print('❌ Error initializing ${future.runtimeType}: $error');
            }),
      ),
    );
  }
}
