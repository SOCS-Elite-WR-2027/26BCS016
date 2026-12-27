import '../models/enums.dart';
import '../models/writing_prompt.dart';

/// Offline-bundled guided writing prompts for Studies, Friends, and Family.
class PromptLibrary {
  PromptLibrary._();

  static const List<WritingPrompt> all = <WritingPrompt>[
    WritingPrompt(
      id: 'studies_1',
      category: JournalCategory.studies,
      title: 'Exam Stress Check-In',
      question: 'Which subject or deadline is weighing on you most right now, and what is one small next step?',
      hint: 'Keep it practical — even 15 minutes of focus counts.',
    ),
    WritingPrompt(
      id: 'friends_1',
      category: JournalCategory.friends,
      title: 'Feeling Heard',
      question: 'Think of a recent conversation with a friend. Did you feel understood, or is there something left unsaid?',
      hint: 'Write freely without worrying about how it sounds.',
    ),
    WritingPrompt(
      id: 'family_1',
      category: JournalCategory.family,
      title: 'One Calm Moment',
      question: 'What is one thing you wish your family understood about your week right now?',
      hint: 'Focus on what you need, not blame.',
    ),
  ];
}
