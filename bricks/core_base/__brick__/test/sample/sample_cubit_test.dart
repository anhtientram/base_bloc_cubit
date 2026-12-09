import 'package:{{project_name.snakeCase()}}/domains/entities/sample/sample_entities.dart';
import 'package:{{project_name.snakeCase()}}/domains/usecases/sample/create_sample_item_usecase.dart';
import 'package:{{project_name.snakeCase()}}/domains/usecases/sample/get_sample_items_usecase.dart';
import 'package:{{project_name.snakeCase()}}/presentations/pages/sample/cubit/sample_cubit.dart';
import 'package:{{project_name.snakeCase()}}/presentations/pages/sample/models/sample_model.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetSampleItemsUseCase extends Mock
    implements GetSampleItemsUseCase {}

class _MockCreateSampleItemUseCase extends Mock
    implements CreateSampleItemUseCase {}

void main() {
  late _MockGetSampleItemsUseCase getSampleItems;
  late _MockCreateSampleItemUseCase createSampleItem;

  final createdAt = DateTime(2026, 1, 1, 9);
  final sampleEntity = SampleItemEntities(
    id: '1',
    name: 'Mục 1',
    description: 'Mô tả 1',
    createdAt: createdAt,
  );
  final sampleModel = SampleItemModel(
    id: '1',
    name: 'Mục 1',
    description: 'Mô tả 1',
    createdAt: createdAt,
  );

  setUpAll(() {
    registerFallbackValue(const CreateSampleItemParams(name: 'fallback'));
  });

  setUp(() {
    getSampleItems = _MockGetSampleItemsUseCase();
    createSampleItem = _MockCreateSampleItemUseCase();
  });

  SampleCubit buildCubit() => SampleCubit(
    getSampleItems: getSampleItems,
    createSampleItem: createSampleItem,
  );

  group('SampleCubit', () {
    blocTest<SampleCubit, SampleState>(
      'load emits loading then success with mapped items',
      build: () {
        when(() => getSampleItems()).thenAnswer((_) async => right([sampleEntity]));
        return buildCubit();
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const SampleState(
          status: SampleStatus.loading,
          action: SampleAction.load,
        ),
        SampleState(
          status: SampleStatus.success,
          action: SampleAction.load,
          items: [sampleModel],
        ),
      ],
    );

    blocTest<SampleCubit, SampleState>(
      'load emits loading then error when repository fails',
      build: () {
        when(
          () => getSampleItems(),
        ).thenAnswer((_) async => left(const Failure('Network error')));
        return buildCubit();
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const SampleState(
          status: SampleStatus.loading,
          action: SampleAction.load,
        ),
        const SampleState(
          status: SampleStatus.error,
          action: SampleAction.load,
          errorMessage: 'Network error',
        ),
      ],
    );

    blocTest<SampleCubit, SampleState>(
      'create emits submitting then prepends new item on success',
      build: () {
        final newEntity = SampleItemEntities(
          id: '2',
          name: 'Mục 2',
          description: 'Mô tả 2',
          createdAt: createdAt,
        );
        when(() => createSampleItem(any())).thenAnswer((_) async => right(newEntity));
        return buildCubit();
      },
      seed: () => SampleState(
        status: SampleStatus.success,
        action: SampleAction.load,
        items: [sampleModel],
      ),
      act: (cubit) => cubit.create(
        const CreateSampleItemParams(name: 'Mục 2', description: 'Mô tả 2'),
      ),
      expect: () => [
        SampleState(
          status: SampleStatus.submitting,
          action: SampleAction.create,
          items: [sampleModel],
        ),
        SampleState(
          status: SampleStatus.success,
          action: SampleAction.create,
          items: [
            SampleItemModel(
              id: '2',
              name: 'Mục 2',
              description: 'Mô tả 2',
              createdAt: createdAt,
            ),
            sampleModel,
          ],
        ),
      ],
    );

    blocTest<SampleCubit, SampleState>(
      'create emits submitting then error while preserving existing items',
      build: () {
        when(
          () => createSampleItem(any()),
        ).thenAnswer((_) async => left(const Failure('Create failed')));
        return buildCubit();
      },
      seed: () => SampleState(
        status: SampleStatus.success,
        action: SampleAction.load,
        items: [sampleModel],
      ),
      act: (cubit) => cubit.create(const CreateSampleItemParams(name: 'Mục 2')),
      expect: () => [
        SampleState(
          status: SampleStatus.submitting,
          action: SampleAction.create,
          items: [sampleModel],
        ),
        SampleState(
          status: SampleStatus.error,
          action: SampleAction.create,
          items: [sampleModel],
          errorMessage: 'Create failed',
        ),
      ],
    );
  });
}
