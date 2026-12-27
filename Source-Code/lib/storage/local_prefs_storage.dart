import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_settings.dart';
import '../models/counsellor_profile.dart';
import '../models/journal_entry.dart';
import '../models/share_record.dart';
import 'journal_storage.dart';

/// SharedPreferences-backed JSON implementation of [JournalStorage].
class LocalPrefsStorage implements JournalStorage {
  static const String _entriesKey = 'confide_circle.v1.entries';
  static const String _draftKey = 'confide_circle.v1.draft';
  static const String _favoritesKey = 'confide_circle.v1.favorite_prompts';
  static const String _counsellorKey = 'confide_circle.v1.counsellor';
  static const String _sharesKey = 'confide_circle.v1.share_records';
  static const String _settingsKey = 'confide_circle.v1.settings';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  @override
  Future<List<JournalEntry>> loadEntries() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_entriesKey);
    if (raw == null) return <JournalEntry>[];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((dynamic e) => JournalEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveEntries(List<JournalEntry> entries) async {
    final prefs = await _prefs;
    await prefs.setString(
      _entriesKey,
      jsonEncode(entries.map((JournalEntry e) => e.toJson()).toList()),
    );
  }

  @override
  Future<JournalEntry?> loadDraft() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_draftKey);
    if (raw == null) return null;
    return JournalEntry.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  @override
  Future<void> saveDraft(JournalEntry? draft) async {
    final prefs = await _prefs;
    if (draft == null) {
      await prefs.remove(_draftKey);
      return;
    }
    await prefs.setString(_draftKey, jsonEncode(draft.toJson()));
  }

  @override
  Future<List<String>> loadFavoritePromptIds() async {
    final prefs = await _prefs;
    return prefs.getStringList(_favoritesKey) ?? <String>[];
  }

  @override
  Future<void> saveFavoritePromptIds(List<String> ids) async {
    final prefs = await _prefs;
    await prefs.setStringList(_favoritesKey, ids);
  }

  @override
  Future<CounsellorProfile?> loadCounsellor() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_counsellorKey);
    if (raw == null) return null;
    return CounsellorProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  @override
  Future<void> saveCounsellor(CounsellorProfile? profile) async {
    final prefs = await _prefs;
    if (profile == null) {
      await prefs.remove(_counsellorKey);
      return;
    }
    await prefs.setString(_counsellorKey, jsonEncode(profile.toJson()));
  }

  @override
  Future<List<ShareRecord>> loadShareRecords() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_sharesKey);
    if (raw == null) return <ShareRecord>[];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((dynamic e) => ShareRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveShareRecords(List<ShareRecord> records) async {
    final prefs = await _prefs;
    await prefs.setString(
      _sharesKey,
      jsonEncode(records.map((ShareRecord e) => e.toJson()).toList()),
    );
  }

  @override
  Future<AppSettings> loadSettings() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_settingsKey);
    if (raw == null) return const AppSettings();
    return AppSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  @override
  Future<void> saveSettings(AppSettings settings) async {
    final prefs = await _prefs;
    await prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }

  @override
  Future<void> clearAll() async {
    final prefs = await _prefs;
    await Future.wait(<Future<bool>>[
      prefs.remove(_entriesKey),
      prefs.remove(_draftKey),
      prefs.remove(_favoritesKey),
      prefs.remove(_counsellorKey),
      prefs.remove(_sharesKey),
      prefs.remove(_settingsKey),
    ]);
  }
}
