import 'package:flutter/material.dart';

import '../models/enums.dart';
import '../theme/app_theme.dart';

/// Soft-tinted pill displaying a journal category (Studies, Friends, Family).
class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.category});

  final JournalCategory category;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = AppTheme.categoryColor(category, brightness);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(AppTheme.categoryIcon(category), size: 15, color: accent),
          const SizedBox(width: 6),
          Text(
            AppTheme.categoryLabel(category),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: accent,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
