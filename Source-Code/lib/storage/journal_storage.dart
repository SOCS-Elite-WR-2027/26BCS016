import '../models/app_settings.dart';
import '../models/counsellor_profile.dart';
import '../models/journal_entry.dart';
import '../models/share_record.dart';

/// Abstract persistence boundary for offline-first journal storage.
abstract class JournalStorage {
  Future<List<JournalEntry>> loadEntries();
  Future<void> saveEntries(List<JournalEntry> entries);

  Future<JournalEntry?> loadDraft();
  Future<void> saveDraft(JournalEntry? draft);

  Future<List<String>> loadFavoritePromptIds();
  Future<void> saveFavoritePromptIds(List<String> ids);

  Future<CounsellorProfile?> loadCounsellor();
  Future<void> saveCounsellor(CounsellorProfile? profile);

  Future<List<ShareRecord>> loadShareRecords();
  Future<void> saveShareRecords(List<ShareRecord> records);

  Future<AppSettings> loadSettings();
  Future<void> saveSettings(AppSettings settings);

  Future<void> clearAll();
}
