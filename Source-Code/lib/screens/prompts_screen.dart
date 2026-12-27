import 'dart:math';

import 'package:flutter/material.dart';

import '../data/prompt_library.dart';
import '../models/enums.dart';
import '../models/writing_prompt.dart';
import '../theme/app_theme.dart';
import '../widgets/prompt_card.dart';

/// Categorized guided writing prompts (Studies, Friends, Family).
class PromptsScreen extends StatefulWidget {
  const PromptsScreen({super.key, this.onWriteWithPrompt});

  final ValueChanged<WritingPrompt>? onWriteWithPrompt;

  @override
  State<PromptsScreen> createState() => _PromptsScreenState();
}

class _PromptsScreenState extends State<PromptsScreen> {
  JournalCategory? _selectedCategory;
  final Set<String> _favorites = <String>{};
  int _shuffleOffset = 0;

  @override
  Widget build(BuildContext context) {
    final baseList = PromptLibrary.all.where((WritingPrompt p) {
      return _selectedCategory == null || p.category == _selectedCategory;
    }).toList();

    final ordered = List<WritingPrompt>.from(baseList);
    if (ordered.length > 1 && _shuffleOffset > 0) {
      ordered.shuffle(Random(_shuffleOffset));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prompts'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Shuffle prompts',
            icon: const Icon(Icons.shuffle_rounded),
            onPressed: () => setState(() => _shuffleOffset++),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: <Widget>[
          Text(
            'Not sure where to start? Pick a calm question below.',
            style: Theme.of(context).textTheme.bodyMedium,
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
          ...ordered.map((WritingPrompt prompt) {
            final isFav = _favorites.contains(prompt.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: PromptCard(
                prompt: prompt,
                isFavorite: isFav,
                onToggleFavorite: () => setState(() {
                  if (isFav) {
                    _favorites.remove(prompt.id);
                  } else {
                    _favorites.add(prompt.id);
                  }
                }),
                onWrite: () => widget.onWriteWithPrompt?.call(prompt),
              ),
            );
          }),
        ],
      ),
    );
  }
}
