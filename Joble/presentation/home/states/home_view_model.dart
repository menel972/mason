import 'package:bloc/bloc.dart';

part of 'home_state.dart';

class HomeViewModel extends Cubit<HomeState> {
  HomeViewModel() : super(HomeState());
}