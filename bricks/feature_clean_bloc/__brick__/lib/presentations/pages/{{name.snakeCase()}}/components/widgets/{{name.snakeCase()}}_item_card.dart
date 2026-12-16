import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../../../../core/themes/app_colors.dart';
import '../../../../widgets/app_card.dart';
import '../../models/{{name.snakeCase()}}_model.dart';

class {{name.pascalCase()}}ItemCard extends StatelessWidget {
  const {{name.pascalCase()}}ItemCard({required this.item, super.key});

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
