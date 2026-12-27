import 'enums.dart';

/// Represents a guided writing prompt grouped by student life area.
class WritingPrompt {
  const WritingPrompt({
    required this.id,
    required this.category,
    required this.title,
    required this.question,
    required this.hint,
  });

  final String id;
  final JournalCategory category;
  final String title;
  final String question;
  final String hint;
}
