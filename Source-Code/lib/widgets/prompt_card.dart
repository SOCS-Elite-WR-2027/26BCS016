import 'package:flutter/material.dart';

import '../models/writing_prompt.dart';
import 'category_chip.dart';

/// Calm guided writing prompt card with category pill, hint, and Write action.
class PromptCard extends StatelessWidget {
  const PromptCard({
    super.key,
    required this.prompt,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.onWrite,
  });

  final WritingPrompt prompt;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onWrite;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                CategoryChip(category: prompt.category),
                const Spacer(),
                IconButton(
                  onPressed: onToggleFavorite,
                  tooltip: isFavorite ? 'Remove favorite' : 'Save prompt',
                  icon: Icon(
                    isFavorite ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    color: isFavorite ? scheme.primary : scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(prompt.title, style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(prompt.question, style: textTheme.bodyLarge),
            const SizedBox(height: 8),
            Text(
              prompt.hint,
              style: textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                onPressed: onWrite,
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Write with this prompt'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
