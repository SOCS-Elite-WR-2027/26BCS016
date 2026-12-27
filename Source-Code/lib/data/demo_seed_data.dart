import '../models/counsellor_profile.dart';
import '../models/enums.dart';
import '../models/journal_entry.dart';

/// Fictional college-demonstration data loaded on first launch only.
class DemoSeedData {
  DemoSeedData._();

  static const String studentDisplayName = 'Aarav Mehta (Demo)';
  static const String studentDemoEmail = 'aarav.mehta@oakridge-school.example';
  static const String studentDemoPasscode = '1234';
  static const String counsellorDemoPasscode = '5678';

  static const CounsellorProfile demoCounsellor = CounsellorProfile(
    id: 'counsellor_demo_1',
    displayName: 'Ms. Priya Nair',
    role: 'School Counsellor (Fictional Demo Contact)',
    email: 'counsellor.demo@oakridge-school.example',
    availability: 'Mon-Fri, 10:00 AM - 3:00 PM • Room 204 (Demo)',
    isFictionalDemo: true,
  );

  static List<JournalEntry> sampleEntries() {
    final now = DateTime.now();
    return <JournalEntry>[
      JournalEntry(
        id: 'seed_1',
        title: 'Pre-board math mock felt overwhelming',
        body: 'Ran out of time on the last two sections. Need to ask my teacher about pacing.',
        category: JournalCategory.studies,
        mood: MoodType.stressed,
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(days: 2)),
        isDemoSeed: true,
      ),
    ];
  }
}
