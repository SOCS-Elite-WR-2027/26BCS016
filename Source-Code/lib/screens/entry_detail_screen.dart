import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/counsellor_profile.dart';
import '../models/enums.dart';
import '../models/journal_entry.dart';
import '../widgets/category_chip.dart';
import '../widgets/mood_badge.dart';
import '../widgets/privacy_badge.dart';
import '../widgets/share_consent_sheet.dart';

/// Read-only view of a single journal entry with edit, delete, and share actions.
class EntryDetailScreen extends StatelessWidget {
  const EntryDetailScreen({
    super.key,
    required this.entry,
    required this.counsellor,
    this.isShared = false,
    this.onEdit,
    this.onDelete,
    this.onShare,
  });

  final JournalEntry entry;
  final CounsellorProfile counsellor;
  final bool isShared;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final void Function(ShareScope scope, String previewText)? onShare;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final dateText = DateFormat('EEEE, MMM d, y').format(entry.updatedAt);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Edit entry',
            icon: const Icon(Icons.edit_outlined),
            onPressed: onEdit,
          ),
          IconButton(
            tooltip: 'Delete entry',
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: onDelete,
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: <Widget>[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                CategoryChip(category: entry.category),
                MoodBadge(mood: entry.mood),
                PrivacyBadge(isShared: isShared),
              ],
            ),
            const SizedBox(height: 16),
            Text(entry.title, style: textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text(dateText, style: textTheme.bodySmall),
            const SizedBox(height: 18),
            Text(
              entry.body.isEmpty ? '(No body text written yet)' : entry.body,
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 28),
            if (!isShared && onShare != null)
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  onPressed: () {
                    showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => ShareConsentSheet(
                        entry: entry,
                        counsellor: counsellor,
                        onConfirmShare: onShare!,
                      ),
                    );
                  },
                  icon: const Icon(Icons.share_outlined),
                  label: const Text('Share with Counsellor (Demo)'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
