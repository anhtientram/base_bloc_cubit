import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../../../core/themes/app_colors.dart';
import '../../../../l10n/gen/l10n.dart';
import '../../../widgets/app_card.dart';
import '../../../widgets/app_state_view.dart';
import '../cubit/{{name.snakeCase()}}_cubit.dart';
import '../models/{{name.snakeCase()}}_model.dart';

class {{name.pascalCase()}}View extends StatelessWidget {
  const {{name.pascalCase()}}View({
    required this.title,
    required this.status,
    required this.items,
    required this.onRefresh,
    this.errorMessage,
    super.key,
  });

  final String title;
  final {{name.pascalCase()}}Status status;
  final List<{{name.pascalCase()}}ItemModel> items;
  final Future<void> Function() onRefresh;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.current;
    final isLoading = status == {{name.pascalCase()}}Status.loading;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            if (isLoading && items.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: AppStateView(title: l10n.loading, isLoading: true),
              )
            else if (status == {{name.pascalCase()}}Status.error && items.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: AppStateView(
                  title:
                      AppStringUtils.nullIfBlank(errorMessage) ??
                      l10n.errorGeneric,
                  icon: Icons.error_outline,
                  actionLabel: l10n.retry,
                  onAction: onRefresh,
                ),
              )
            else if (items.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: AppStateView(title: l10n.sampleEmpty),
              )
            else
              SliverPadding(
                padding: EdgeInsets.all(AppSpacing.s16.w),
                sliver: SliverList.separated(
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
                      _{{name.pascalCase()}}ItemCard(item: items[index]),
                  separatorBuilder: (_, _) =>
                      SizedBox(height: AppSpacing.s8.h),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _{{name.pascalCase()}}ItemCard extends StatelessWidget {
  const _{{name.pascalCase()}}ItemCard({required this.item});

  final {{name.pascalCase()}}ItemModel item;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.title, style: Theme.of(context).textTheme.titleMedium),
          if (item.subtitle != null) ...[
            SizedBox(height: AppSpacing.s4.h),
            Text(
              item.subtitle!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
