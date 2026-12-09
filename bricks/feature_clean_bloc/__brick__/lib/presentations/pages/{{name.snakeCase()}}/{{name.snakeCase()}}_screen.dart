import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/snackbar_helper.dart';
import '../../../domains/usecases/{{name.snakeCase()}}/get_{{name.snakeCase()}}_items_usecase.dart';
import '../../../l10n/gen/l10n.dart';
import 'components/{{name.snakeCase()}}_view.dart';
import 'cubit/{{name.snakeCase()}}_cubit.dart';

class {{name.pascalCase()}}Screen extends StatelessWidget {
  const {{name.pascalCase()}}Screen({
    this.getItems,
    super.key,
  });

  final Get{{name.pascalCase()}}ItemsUseCase? getItems;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => {{name.pascalCase()}}Cubit(
        getItems: getItems ?? getIt<Get{{name.pascalCase()}}ItemsUseCase>(),
      )..load(),
      child: const _{{name.pascalCase()}}ScreenBody(),
    );
  }
}

class _{{name.pascalCase()}}ScreenBody extends StatelessWidget {
  const _{{name.pascalCase()}}ScreenBody();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.current;
    return BlocConsumer<{{name.pascalCase()}}Cubit, {{name.pascalCase()}}State>(
      listener: (context, state) {
        if (state.status == {{name.pascalCase()}}Status.error) {
          final message =
              AppStringUtils.nullIfBlank(state.errorMessage) ??
              l10n.errorGeneric;
          SnackBarHelper.error(context, message: message);
        }
      },
      builder: (context, state) {
        return {{name.pascalCase()}}View(
          title: '{{name.titleCase()}}',
          status: state.status,
          items: state.items,
          errorMessage: state.errorMessage,
          onRefresh: context.read<{{name.pascalCase()}}Cubit>().load,
        );
      },
    );
  }
}
