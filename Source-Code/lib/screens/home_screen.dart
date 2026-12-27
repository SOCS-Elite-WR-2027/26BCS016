import 'package:flutter/material.dart';

import '../data/demo_seed_data.dart';
import '../data/prompt_library.dart';
import '../models/enums.dart';
import '../models/journal_entry.dart';
import '../models/writing_prompt.dart';
import '../theme/app_theme.dart';
import '../widgets/entry_card.dart';
import '../widgets/prompt_card.dart';

/// Peaceful home dashboard featuring Privacy Status, New Entry, Guided Prompts,
/// and discreet Recent Entries.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.entries,
    this.sharedEntryIds = const <String>{},
    this.pinEnabled = false,
    this.onNewEntry,
    this.onStartWriting,
    this.onWriteWithPrompt,
    this.onOpenEntry,
    this.onOpenJournal,
    this.onOpenPrompts,
    this.onOpenCircle,
  });

  final List<JournalEntry> entries;
  final Set<String> sharedEntryIds;
  final bool pinEnabled;
  final VoidCallback? onNewEntry;
  final ValueChanged<JournalCategory>? onStartWriting;
  final ValueChanged<WritingPrompt>? onWriteWithPrompt;
  final ValueChanged<JournalEntry>? onOpenEntry;
  final VoidCallback? onOpenJournal;
  final VoidCallback? onOpenPrompts;
  final VoidCallback? onOpenCircle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final featuredPrompt = PromptLibrary.all.first;
    final recentEntries = entries.take(3).toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: <Widget>[
            // Header
            Text('Take a quiet moment', style: textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(DemoSeedData.studentDisplayName, style: textTheme.bodyMedium),
            const SizedBox(height: 16),

            // 1. Privacy Status
            Card(
              child: InkWell(
                onTap: onOpenCircle,
                borderRadius: BorderRadius.circular(18),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: <Widget>[
                      CircleAvatar(
                        backgroundColor: scheme.primaryContainer,
                        foregroundColor: scheme.onPrimaryContainer,
                        child: const Icon(Icons.lock_outline_rounded),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Privacy Status: On-Device Only',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              pinEnabled
                                  ? 'Private by default • Local PIN enabled'
                                  : 'Private by default • No automatic sharing',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: scheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 2. New Entry
            Card(
              color: scheme.primaryContainer.withValues(alpha: 0.35),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'How is your headspace today?',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Write freely about what is on your mind. Every new entry starts private.',
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: onNewEntry,
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('New Entry'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: JournalCategory.values.map((JournalCategory cat) {
                        final accent = AppTheme.categoryColor(
                          cat,
                          Theme.of(context).brightness,
                        );
                        return ActionChip(
                          avatar: Icon(
                            AppTheme.categoryIcon(cat),
                            size: 18,
                            color: accent,
                          ),
                          label: Text(AppTheme.categoryLabel(cat)),
                          backgroundColor: scheme.surface,
                          onPressed: () => onStartWriting?.call(cat),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),

            // 3. Recent Entries
            Row(
              children: <Widget>[
                Text('Recent Entries', style: textTheme.titleMedium),
                const Spacer(),
                TextButton(
                  onPressed: onOpenJournal,
                  child: const Text('See All'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (recentEntries.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Text(
                    'No reflections yet. Tap New Entry above whenever you feel ready.',
                    style: textTheme.bodyMedium,
                  ),
                ),
              )
            else
              ...recentEntries.map(
                (JournalEntry entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: EntryCard(
                    entry: entry,
                    isShared: sharedEntryIds.contains(entry.id),
                    onTap: () => onOpenEntry?.call(entry),
                  ),
                ),
              ),
            const SizedBox(height: 16),

            // 4. Guided Prompts
            Row(
              children: <Widget>[
                Text('Guided Prompts', style: textTheme.titleMedium),
                const Spacer(),
                TextButton(
                  onPressed: onOpenPrompts,
                  child: const Text('More Prompts'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            PromptCard(
              prompt: featuredPrompt,
              onWrite: () => onWriteWithPrompt?.call(featuredPrompt),
            ),
          ],
        ),
      ),
    );
  }
}
