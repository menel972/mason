import 'package:flutter_bloc/flutter_bloc.dart';

part 'init_state.dart';

class InitViewModel extends Cubit<InitState> {
  InitViewModel() : super(InitState());
}
