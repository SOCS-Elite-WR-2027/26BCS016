import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/journal_entry.dart';
import 'category_chip.dart';
import 'mood_badge.dart';
import 'privacy_badge.dart';

/// Discreet journal entry card with clear spacing and no raw body text leak.
class EntryCard extends StatelessWidget {
  const EntryCard({
    super.key,
    required this.entry,
    this.isShared = false,
    this.onTap,
  });

  final JournalEntry entry;
  final bool isShared;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dateText = DateFormat('MMM d, y').format(entry.updatedAt);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  CategoryChip(category: entry.category),
                  const SizedBox(width: 8),
                  MoodBadge(mood: entry.mood),
                  const Spacer(),
                  PrivacyBadge(isShared: isShared),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                entry.title,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Text(
                dateText,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
