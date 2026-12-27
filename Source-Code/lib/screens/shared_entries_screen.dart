import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/counsellor_profile.dart';
import '../models/journal_entry.dart';
import '../models/share_record.dart';
import '../widgets/privacy_badge.dart';

/// Displays entries that were explicitly demo-shared with the fictional counsellor.
class SharedEntriesScreen extends StatelessWidget {
  const SharedEntriesScreen({
    super.key,
    required this.entries,
    required this.shareRecords,
    required this.counsellor,
    this.onOpenEntry,
    this.onRevokeShare,
    this.onOpenJournal,
    this.onOpenCounsellorDashboard,
  });

  final List<JournalEntry> entries;
  final List<ShareRecord> shareRecords;
  final CounsellorProfile counsellor;
  final ValueChanged<JournalEntry>? onOpenEntry;
  final ValueChanged<ShareRecord>? onRevokeShare;
  final VoidCallback? onOpenJournal;
  final VoidCallback? onOpenCounsellorDashboard;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Entries'),
        actions: <Widget>[
          TextButton.icon(
            onPressed: onOpenCounsellorDashboard,
            icon: const Icon(Icons.support_agent_rounded, size: 18),
            label: const Text('Counsellor View'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: <Widget>[
          Card(
            color: scheme.tertiaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(Icons.info_outline_rounded, color: scheme.onTertiaryContainer),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Trusted Counsellor: ${counsellor.displayName}',
                          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Demo mode — shared previews are stored locally on this device only. Nothing is sent over a network.',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          if (shareRecords.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: <Widget>[
                    Icon(Icons.lock_outline_rounded, size: 40, color: scheme.primary),
                    const SizedBox(height: 12),
                    Text(
                      'Nothing shared right now',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'All of your reflections are private. Open any entry in your Journal if you want to review and share it.',
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.tonalIcon(
                      onPressed: onOpenJournal,
                      icon: const Icon(Icons.book_outlined),
                      label: const Text('Go to Journal'),
                    ),
                  ],
                ),
              ),
            )
          else
            ...shareRecords.map((ShareRecord record) {
              final entry = entries.cast<JournalEntry?>().firstWhere(
                    (JournalEntry? e) => e?.id == record.entryId,
                    orElse: () => null,
                  );
              final sharedDate = DateFormat('MMM d, y • h:mm a').format(record.sharedAt);

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            const PrivacyBadge(isShared: true),
                            const Spacer(),
                            Text(sharedDate, style: textTheme.bodySmall),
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
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            if (entry != null)
                              TextButton(
                                onPressed: () => onOpenEntry?.call(entry),
                                child: const Text('View Entry'),
                              ),
                            const SizedBox(width: 8),
                            OutlinedButton(
                              onPressed: () => onRevokeShare?.call(record),
                              child: const Text('Revoke Local Share'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
