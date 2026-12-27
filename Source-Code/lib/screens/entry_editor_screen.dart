import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/enums.dart';
import '../models/journal_entry.dart';
import '../models/writing_prompt.dart';
import '../theme/app_theme.dart';

/// Distraction-free journal writing screen with title, date, writing area, and save button.
class EntryEditorScreen extends StatefulWidget {
  const EntryEditorScreen({
    super.key,
    this.existingEntry,
    this.initialCategory,
    this.prompt,
  });

  final JournalEntry? existingEntry;
  final JournalCategory? initialCategory;
  final WritingPrompt? prompt;

  @override
  State<EntryEditorScreen> createState() => _EntryEditorScreenState();
}

class _EntryEditorScreenState extends State<EntryEditorScreen> {
  late JournalCategory _category;
  late MoodType _mood;
  late DateTime _selectedDate;
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingEntry;
    _category = existing?.category ??
        widget.prompt?.category ??
        widget.initialCategory ??
        JournalCategory.studies;
    _mood = existing?.mood ?? MoodType.calm;
    _selectedDate = existing?.createdAt ?? DateTime.now();
    _titleController = TextEditingController(
      text: existing?.title ?? widget.prompt?.title ?? '',
    );
    _bodyController = TextEditingController(text: existing?.body ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
    );
    if (picked != null) {
      setState(() {
        _selectedDate = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _selectedDate.hour,
          _selectedDate.minute,
        );
      });
    }
  }

  void _saveEntry() {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    if (title.isEmpty && body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add a title or a few words before saving.'),
        ),
      );
      return;
    }

    final now = DateTime.now();
    final existing = widget.existingEntry;
    final entry = JournalEntry(
      id: existing?.id ?? 'entry_${now.microsecondsSinceEpoch}',
      title: title.isNotEmpty ? title : 'Untitled Reflection',
      body: body,
      category: _category,
      mood: _mood,
      promptId: existing?.promptId ?? widget.prompt?.id,
      createdAt: _selectedDate,
      updatedAt: now,
      isDemoSeed: existing?.isDemoSeed ?? false,
    );

    Navigator.of(context).pop(entry);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final dateText = DateFormat('EEE, MMM d, y').format(_selectedDate);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingEntry == null ? 'New Entry' : 'Edit Entry'),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              onPressed: _saveEntry,
              icon: const Icon(Icons.check_rounded, size: 18),
              label: const Text('Save'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          children: <Widget>[
            if (widget.prompt != null) ...<Widget>[
              Card(
                color: scheme.primaryContainer.withValues(alpha: 0.35),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    widget.prompt!.question,
                    style: textTheme.bodyMedium?.copyWith(color: scheme.onSurface),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Date selector
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: scheme.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                      color: scheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Text(dateText, style: textTheme.bodyMedium?.copyWith(color: scheme.onSurface)),
                    const Spacer(),
                    Text(
                      'Change date',
                      style: textTheme.labelMedium?.copyWith(color: scheme.primary),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Title input
            TextField(
              controller: _titleController,
              style: textTheme.titleMedium,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'Give this reflection a short title...',
              ),
            ),
            const SizedBox(height: 16),

            // Topic & Mood
            Text('Topic', style: textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: JournalCategory.values.map((JournalCategory cat) {
                return ChoiceChip(
                  label: Text(AppTheme.categoryLabel(cat)),
                  selected: _category == cat,
                  onSelected: (_) => setState(() => _category = cat),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            Text('Mood', style: textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: MoodType.values.map((MoodType mood) {
                return ChoiceChip(
                  label: Text(AppTheme.moodLabel(mood)),
                  selected: _mood == mood,
                  onSelected: (_) => setState(() => _mood = mood),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),

            // Writing area
            TextField(
              controller: _bodyController,
              minLines: 10,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              style: textTheme.bodyLarge,
              decoration: const InputDecoration(
                labelText: 'Your thoughts',
                hintText: 'Write freely. Everything stays private on your device.',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 22),

            // Save button
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _saveEntry,
                icon: const Icon(Icons.lock_outline_rounded),
                label: const Text('Save Private Entry'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
