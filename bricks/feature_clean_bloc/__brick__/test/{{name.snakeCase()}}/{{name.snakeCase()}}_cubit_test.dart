import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:{{project_name.snakeCase()}}/domains/entities/{{name.snakeCase()}}/{{name.snakeCase()}}_entities.dart';
import 'package:{{project_name.snakeCase()}}/domains/usecases/{{name.snakeCase()}}/get_{{name.snakeCase()}}_items_usecase.dart';
import 'package:{{project_name.snakeCase()}}/presentations/pages/{{name.snakeCase()}}/cubit/{{name.snakeCase()}}_cubit.dart';
import 'package:{{project_name.snakeCase()}}/presentations/pages/{{name.snakeCase()}}/models/{{name.snakeCase()}}_model.dart';

class _MockGet{{name.pascalCase()}}ItemsUseCase extends Mock
    implements Get{{name.pascalCase()}}ItemsUseCase {}

void main() {
  late _MockGet{{name.pascalCase()}}ItemsUseCase getItems;

  const entity = {{name.pascalCase()}}ItemEntity(
    id: '1',
    title: 'Sample',
    subtitle: 'Subtitle',
  );
  const model = {{name.pascalCase()}}ItemModel(
    id: '1',
    title: 'Sample',
    subtitle: 'Subtitle',
  );

  setUp(() {
    getItems = _MockGet{{name.pascalCase()}}ItemsUseCase();
  });

  {{name.pascalCase()}}Cubit buildCubit() => {{name.pascalCase()}}Cubit(
    getItems: getItems,
  );

  group('{{name.pascalCase()}}Cubit', () {
    blocTest<{{name.pascalCase()}}Cubit, {{name.pascalCase()}}State>(
      'load emits loading then success with mapped items',
      build: () {
        when(() => getItems()).thenAnswer((_) async => right([entity]));
        return buildCubit();
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const {{name.pascalCase()}}State(
          status: {{name.pascalCase()}}Status.loading,
          action: {{name.pascalCase()}}Action.load,
        ),
        const {{name.pascalCase()}}State(
          status: {{name.pascalCase()}}Status.success,
          action: {{name.pascalCase()}}Action.load,
          items: [model],
        ),
      ],
    );

    blocTest<{{name.pascalCase()}}Cubit, {{name.pascalCase()}}State>(
      'load preserves API error message when present',
      build: () {
        when(
          () => getItems(),
        ).thenAnswer((_) async => left(const Failure('API error message')));
        return buildCubit();
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const {{name.pascalCase()}}State(
          status: {{name.pascalCase()}}Status.loading,
          action: {{name.pascalCase()}}Action.load,
        ),
        const {{name.pascalCase()}}State(
          status: {{name.pascalCase()}}Status.error,
          action: {{name.pascalCase()}}Action.load,
          errorMessage: 'API error message',
        ),
      ],
    );

    blocTest<{{name.pascalCase()}}Cubit, {{name.pascalCase()}}State>(
      'load keeps null errorMessage so Screen falls back to l10n',
      build: () {
        when(() => getItems()).thenAnswer((_) async => left(const Failure(null)));
        return buildCubit();
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const {{name.pascalCase()}}State(
          status: {{name.pascalCase()}}Status.loading,
          action: {{name.pascalCase()}}Action.load,
        ),
        const {{name.pascalCase()}}State(
          status: {{name.pascalCase()}}Status.error,
          action: {{name.pascalCase()}}Action.load,
        ),
      ],
    );
  });
}
