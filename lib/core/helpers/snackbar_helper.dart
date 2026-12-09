import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../themes/app_text_style.dart';
import 'unauthorized_session_handler.dart';

/// Semantic snackbars for success, error, and warning feedback.
///
/// Wraps [WidgetUtils.showSnackBar] with design-system colors so callers only
/// pass [message] (and optional actions). Use [custom] when colors fall
/// outside the standard success/error/warning palette.
final class SnackBarHelper {
  SnackBarHelper._();

  static void success(
    BuildContext context, {
    required String message,
    EdgeInsetsGeometry? margin,
    TextStyle? textStyle,
    Duration? duration,
    Widget? icon,
    String? actionLabel,
    VoidCallback? onAction,
    TextStyle? actionTextStyle,
  }) {
    _show(
      context,
      message: message,
      foregroundColor: AppColors.textPrimary,
      backgroundColor: AppColors.colorSnackbar,
      borderColor: AppColors.green600,
      margin: margin,
      textStyle: textStyle,
      duration: duration,
      icon:
          icon ??
          Icon(Icons.check_circle_outline, color: AppColors.green600, size: 24),
      actionLabel: actionLabel,
      onAction: onAction,
      actionTextStyle: actionTextStyle,
    );
  }

  static void error(
    BuildContext context, {
    required String message,
    EdgeInsetsGeometry? margin,
    TextStyle? textStyle,
    Duration? duration,
    Widget? icon,
    String? actionLabel,
    VoidCallback? onAction,
    TextStyle? actionTextStyle,
  }) {
    if (UnauthorizedSessionHandler.isHandling) return;
    _show(
      context,
      message: message,
      foregroundColor: AppColors.textPrimary,
      backgroundColor: AppColors.colorSnackbarError,
      borderColor: AppColors.rose600,
      margin: margin,
      textStyle: textStyle,
      duration: duration,
      icon:
          icon ??
          Icon(
            Icons.highlight_off_outlined,
            color: AppColors.rose600,
            size: 24,
          ),
      actionLabel: actionLabel,
      onAction: onAction,
      actionTextStyle: actionTextStyle,
    );
  }

  static void warning(
    BuildContext context, {
    required String message,
    EdgeInsetsGeometry? margin,
    TextStyle? textStyle,
    Duration? duration,
    Widget? icon,
    String? actionLabel,
    VoidCallback? onAction,
    TextStyle? actionTextStyle,
  }) {
    _show(
      context,
      message: message,
      foregroundColor: AppColors.textPrimary,
      backgroundColor: AppColors.ochre50,
      borderColor: AppColors.ochre600,
      margin: margin,
      textStyle: textStyle,
      duration: duration,
      icon:
          icon ??
          Icon(Icons.error_outline, color: AppColors.ochre600, size: 24),
      actionLabel: actionLabel,
      onAction: onAction,
      actionTextStyle: actionTextStyle,
    );
  }

  static void custom(
    BuildContext context, {
    required String message,
    required Color foregroundColor,
    required Color backgroundColor,
    Color? borderColor,
    EdgeInsetsGeometry? margin,
    TextStyle? textStyle,
    Duration? duration,
    Widget? icon,
    String? actionLabel,
    VoidCallback? onAction,
    TextStyle? actionTextStyle,
  }) {
    _show(
      context,
      message: message,
      foregroundColor: foregroundColor,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      margin: margin,
      textStyle: textStyle,
      duration: duration,
      icon: icon,
      actionLabel: actionLabel,
      onAction: onAction,
      actionTextStyle: actionTextStyle,
    );
  }

  static void _show(
    BuildContext context, {
    required String message,
    required Color foregroundColor,
    required Color backgroundColor,
    Color? borderColor,
    EdgeInsetsGeometry? margin,
    TextStyle? textStyle,
    Duration? duration,
    Widget? icon,
    String? actionLabel,
    VoidCallback? onAction,
    TextStyle? actionTextStyle,
  }) {
    final trimmedMessage = message.trim();
    final visibleMessage =
        trimmedMessage.isEmpty ||
            trimmedMessage.toLowerCase() == 'null' ||
            trimmedMessage.contains('Null check operator used on a null value')
        ? null
        : trimmedMessage;
    if (visibleMessage == null) return;

    WidgetUtils.showSnackBar(
      context: context,
      title: visibleMessage,
      color: foregroundColor,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      margin: margin,
      textStyle:
          textStyle ??
          AppTextStyle().bodyBase.copyWith(color: AppColors.textPrimary),
      duration: duration,
      icon: icon,
      actionLabel: actionLabel,
      onAction: onAction,
      actionTextStyle: actionTextStyle,
    );
  }
}
