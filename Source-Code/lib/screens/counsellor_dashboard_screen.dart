import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/counsellor_profile.dart';
import '../models/enums.dart';
import '../models/journal_entry.dart';
import '../models/share_record.dart';
import '../widgets/category_chip.dart';
import '../widgets/mood_badge.dart';

/// Separate Counsellor Dashboard displaying ONLY entries explicitly shared
/// with the counsellor. Unshared private entries are never shown here.
class CounsellorDashboardScreen extends StatelessWidget {
  const CounsellorDashboardScreen({
    super.key,
    required this.counsellor,
    required this.entries,
    required this.shareRecords,
  });

  final CounsellorProfile counsellor;
  final List<JournalEntry> entries;
  final List<ShareRecord> shareRecords;

  void _showSharedPreviewDialog(
    BuildContext context,
    ShareRecord record,
    JournalEntry? entry,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final sharedDate = DateFormat('MMM d, y • h:mm a').format(record.sharedAt);

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: Text(entry?.title ?? 'Shared Reflection'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '${record.scope == ShareScope.summaryOnly ? 'Summary Only' : 'Full Entry'} • $sharedDate',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Text(record.sharedPreviewText, style: textTheme.bodyLarge),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Strictly filter to records belonging to this counsellor and not revoked.
    final visibleRecords = shareRecords.where((ShareRecord r) {
      return r.counsellorId == counsellor.id && r.revokedAt == null;
    }).toList();

    final summaryCount = visibleRecords
        .where((ShareRecord r) => r.scope == ShareScope.summaryOnly)
        .length;
    final fullCount = visibleRecords
        .where((ShareRecord r) => r.scope == ShareScope.fullEntry)
        .length;

    return Scaffold(
      appBar: AppBar(title: const Text('Counsellor Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: <Widget>[
            // Counsellor header & strict visibility boundary notice
            Card(
              color: scheme.secondaryContainer.withValues(alpha: 0.45),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        CircleAvatar(
                          backgroundColor: scheme.primaryContainer,
                          foregroundColor: scheme.onPrimaryContainer,
                          child: const Icon(Icons.support_agent_rounded),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                counsellor.displayName,
                                style: textTheme.titleMedium,
                              ),
                              Text(
                                counsellor.role,
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Strict Privacy Boundary: Only entries explicitly shared by the student appear here. Private entries remain invisible.',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Shared count summary
            Row(
              children: <Widget>[
                Expanded(
                  child: _CountCard(
                    label: 'Shared With You',
                    count: visibleRecords.length,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CountCard(
                    label: 'Summaries',
                    count: summaryCount,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CountCard(
                    label: 'Full Entries',
                    count: fullCount,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            Text('Shared Student Reflections', style: textTheme.titleMedium),
            const SizedBox(height: 10),

            if (visibleRecords.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: <Widget>[
                      Icon(
                        Icons.inbox_outlined,
                        size: 40,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No shared entries yet',
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'When a student explicitly shares an entry or summary, it will appear in this inbox.',
                        style: textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              ...visibleRecords.map((ShareRecord record) {
                final entry = entries.cast<JournalEntry?>().firstWhere(
                      (JournalEntry? e) => e?.id == record.entryId,
                      orElse: () => null,
                    );
                final sharedDate =
                    DateFormat('MMM d, y • h:mm a').format(record.sharedAt);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: InkWell(
                      onTap: () =>
                          _showSharedPreviewDialog(context, record, entry),
                      borderRadius: BorderRadius.circular(18),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                if (entry != null) ...<Widget>[
                                  CategoryChip(category: entry.category),
                                  const SizedBox(width: 8),
                                  MoodBadge(mood: entry.mood),
                                ],
                                const Spacer(),
                                Chip(
                                  label: Text(
                                    record.scope == ShareScope.summaryOnly
                                        ? 'Summary'
                                        : 'Full Entry',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              entry?.title ?? 'Shared Reflection',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              record.sharedPreviewText,
                              style: textTheme.bodyMedium,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Shared $sharedDate',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard({required this.label, required this.count});

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: <Widget>[
            Text('$count', style: textTheme.titleLarge),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.labelSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
