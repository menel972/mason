import 'package:bloc/bloc.dart';

part of '{{name.snakeCase()}}_state.dart';

class {{name.pascalCase()}}ViewModel extends Cubit<{{name.pascalCase()}}State> {
  {{name.pascalCase()}}ViewModel() : super({{name.pascalCase()}}State());
}