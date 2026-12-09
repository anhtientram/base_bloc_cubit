import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../core/themes/app_colors.dart';
import '../../core/themes/app_spacing.dart';
import 'app_button.dart';
import 'app_loading.dart';

class AppStateView extends StatelessWidget {
  const AppStateView({
    required this.title,
    this.description,
    this.isLoading = false,
    this.actionLabel,
    this.onAction,
    this.icon,
    super.key,
  });

  final String title;
  final String? description;
  final bool isLoading;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.s24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLoading)
              const AppLoading(size: 32)
            else
              Icon(
                icon ?? Icons.inbox_outlined,
                size: 48.r,
                color: AppColors.textSecondary,
              ),
            SizedBox(height: AppSpacing.s12.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (description != null && description!.trim().isNotEmpty) ...[
              SizedBox(height: AppSpacing.s8.h),
              Text(
                description!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: AppSpacing.s16.h),
              AppButton(
                label: actionLabel!,
                onPressed: onAction,
                fullWidth: false,
                size: AppButtonSize.small,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
