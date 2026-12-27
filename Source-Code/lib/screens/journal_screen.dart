import 'package:flutter/material.dart';

import '../models/enums.dart';
import '../models/journal_entry.dart';
import '../theme/app_theme.dart';
import '../widgets/entry_card.dart';

/// Searchable and filterable list of private and demo-shared journal entries.
class JournalScreen extends StatefulWidget {
  const JournalScreen({
    super.key,
    required this.entries,
    this.sharedEntryIds = const <String>{},
    this.onNewEntry,
    this.onOpenEntry,
  });

  final List<JournalEntry> entries;
  final Set<String> sharedEntryIds;
  final VoidCallback? onNewEntry;
  final ValueChanged<JournalEntry>? onOpenEntry;

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  JournalCategory? _selectedCategory;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.entries.where((JournalEntry entry) {
      final matchesCategory =
          _selectedCategory == null || entry.category == _selectedCategory;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          entry.title.toLowerCase().contains(q) ||
          entry.body.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Journal')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.onNewEntry,
        icon: const Icon(Icons.edit_outlined),
        label: const Text('New Entry'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
        children: <Widget>[
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search your private reflections...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
            onChanged: (String value) => setState(() => _query = value),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: 8),
                ...JournalCategory.values.map((JournalCategory cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(AppTheme.categoryLabel(cat)),
                      selected: _selectedCategory == cat,
                      onSelected: (_) => setState(() {
                        _selectedCategory = _selectedCategory == cat ? null : cat;
                      }),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Column(
                children: <Widget>[
                  Icon(
                    Icons.spa_outlined,
                    size: 40,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No entries match your filter yet',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Try clearing the search or start a quiet new reflection.',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else
            ...filtered.map(
              (JournalEntry entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: EntryCard(
                  entry: entry,
                  isShared: widget.sharedEntryIds.contains(entry.id),
                  onTap: () => widget.onOpenEntry?.call(entry),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
