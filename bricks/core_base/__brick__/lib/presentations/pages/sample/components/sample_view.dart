import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../../../core/themes/app_colors.dart';
import '../../../../core/themes/app_spacing.dart';
import '../../../../l10n/gen/l10n.dart';
import '../../../widgets/app_card.dart';
import '../../../widgets/app_state_view.dart';
import '../cubit/sample_cubit.dart';
import '../models/sample_localization.dart';
import '../models/sample_model.dart';

class SampleView extends StatelessWidget {
  const SampleView({
    required this.status,
    required this.items,
    required this.environmentName,
    required this.onRefresh,
    required this.onCreate,
    super.key,
  });

  final SampleStatus status;
  final List<SampleItemModel> items;
  final String environmentName;
  final Future<void> Function() onRefresh;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.current;
    final isLoading = status == SampleStatus.loading;
    final isSubmitting = status == SampleStatus.submitting;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sampleModuleTitle),
        actions: [
          IconButton(
            tooltip: l10n.sampleRefresh,
            onPressed: isLoading ? null : onRefresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: isSubmitting ? null : onCreate,
        icon: const Icon(Icons.add),
        label: Text(l10n.sampleCreate),
      ),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.s16.w,
                AppSpacing.s16.h,
                AppSpacing.s16.w,
                AppSpacing.s8.h,
              ),
              sliver: SliverToBoxAdapter(
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.sampleModuleDescription,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      SizedBox(height: AppSpacing.s8.h),
                      Text(
                        l10n.sampleModuleHint,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: AppSpacing.s8.h),
                      Text(
                        l10n.apiEnvironment(environmentName),
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.s16.w,
                AppSpacing.s8.h,
                AppSpacing.s16.w,
                AppSpacing.s8.h,
              ),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.sampleItemsTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.s10.w,
                        vertical: AppSpacing.s4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryLight,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${items.length}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.secondaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (isLoading && items.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: AppStateView(
                  title: l10n.sampleItemsTitle,
                  isLoading: true,
                ),
              )
            else if (status == SampleStatus.error && items.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: AppStateView(
                  title: l10n.sampleLoadError,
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
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.s16.w,
                  AppSpacing.s8.h,
                  AppSpacing.s16.w,
                  AppSpacing.s96.h,
                ),
                sliver: SliverList.separated(
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
                      _SampleItemCard(item: items[index]),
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

class _SampleItemCard extends StatelessWidget {
  const _SampleItemCard({required this.item});

  final SampleItemModel item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.current;
    final isActive = item.status.isActive;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              SizedBox(width: AppSpacing.s8.w),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.s8.w,
                  vertical: AppSpacing.s2.h,
                ),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.secondaryLight
                      : AppColors.neutral100,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  l10n.sampleItemStatusLabel(item.status),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: isActive
                        ? AppColors.secondaryDark
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          if (item.description != null) ...[
            SizedBox(height: AppSpacing.s6.h),
            Text(item.description!),
          ],
          if (item.createdAt != null) ...[
            SizedBox(height: AppSpacing.s10.h),
            Text(
              AppDateFormatter.format(item.createdAt),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
