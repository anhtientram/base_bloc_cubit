import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domains/usecases/{{name.snakeCase()}}/get_{{name.snakeCase()}}_items_usecase.dart';
import '../models/{{name.snakeCase()}}_model.dart';
import '../models/{{name.snakeCase()}}_presentations_mapper.dart';

part '{{name.snakeCase()}}_state.dart';

class {{name.pascalCase()}}Cubit extends Cubit<{{name.pascalCase()}}State> {
  {{name.pascalCase()}}Cubit({
    required this._getItems,
  }) : super(const {{name.pascalCase()}}State());

  final Get{{name.pascalCase()}}ItemsUseCase _getItems;

  Future<void> load() async {
    emit(
      state.copyWith(
        status: {{name.pascalCase()}}Status.loading,
        action: {{name.pascalCase()}}Action.load,
        errorMessage: null,
      ),
    );
    final result = await _getItems();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: {{name.pascalCase()}}Status.error,
          action: {{name.pascalCase()}}Action.load,
          errorMessage: failure.message,
        ),
      ),
      (items) => emit(
        state.copyWith(
          status: {{name.pascalCase()}}Status.success,
          action: {{name.pascalCase()}}Action.load,
          items: items
              .map({{name.pascalCase()}}PresentationsMapper.toItemModel)
              .toList(),
          errorMessage: null,
        ),
      ),
    );
  }
}
