import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../../../../core/themes/app_colors.dart';
import '../../../../../core/themes/app_radius.dart';
import '../../../../../core/themes/app_spacing.dart';
import '../../../../../l10n/gen/l10n.dart';
import '../../../../widgets/app_card.dart';
import '../../models/sample_localization.dart';
import '../../models/sample_model.dart';

class SampleItemCard extends StatelessWidget {
  const SampleItemCard({required this.item, super.key});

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
                  borderRadius: BorderRadius.circular(AppRadius.radiusPill),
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
