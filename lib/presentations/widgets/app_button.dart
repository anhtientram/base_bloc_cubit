import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../core/themes/app_spacing.dart';
import 'app_loading.dart';

enum AppButtonVariant { primary, secondary }

enum AppButtonSize { small, medium, large }

class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.fullWidth = true,
    this.isLoading = false,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool fullWidth;
  final bool isLoading;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final padding = switch (size) {
      AppButtonSize.small => EdgeInsets.symmetric(
        horizontal: AppSpacing.s12.w,
        vertical: AppSpacing.s8.h,
      ),
      AppButtonSize.medium => EdgeInsets.symmetric(
        horizontal: AppSpacing.s20.w,
        vertical: AppSpacing.s12.h,
      ),
      AppButtonSize.large => EdgeInsets.symmetric(
        horizontal: AppSpacing.s24.w,
        vertical: AppSpacing.s16.h,
      ),
    };

    final effectiveOnPressed = isLoading ? null : onPressed;
    final child = Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          const AppLoading(size: 16, strokeWidth: 2),
          SizedBox(width: AppSpacing.s8.w),
        ] else if (icon != null) ...[
          icon!,
          SizedBox(width: AppSpacing.s8.w),
        ],
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );

    final style = ButtonStyle(padding: WidgetStateProperty.all(padding));
    final button = switch (variant) {
      AppButtonVariant.primary => ElevatedButton(
        style: style,
        onPressed: effectiveOnPressed,
        child: child,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        style: style,
        onPressed: effectiveOnPressed,
        child: child,
      ),
    };

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }
}
