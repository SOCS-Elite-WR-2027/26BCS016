import 'package:flutter/foundation.dart';

import '../models/app_settings.dart';
import '../models/counsellor_profile.dart';
import '../models/journal_entry.dart';
import '../models/share_record.dart';
import '../services/share_transport.dart';
import '../storage/journal_storage.dart';

/// Central application state coordinating storage, prompts, and local demo sharing.
class JournalController extends ChangeNotifier {
  JournalController({
    required JournalStorage storage,
    required ShareTransport shareTransport,
  })  : _storage = storage,
        _shareTransport = shareTransport;

  final JournalStorage _storage;
  final ShareTransport _shareTransport;

  List<JournalEntry> entries = <JournalEntry>[];
  List<String> favoritePromptIds = <String>[];
  CounsellorProfile? counsellor;
  List<ShareRecord> shareRecords = <ShareRecord>[];
  AppSettings settings = const AppSettings();

  /// Loads persisted data from [JournalStorage].
  Future<void> initialize() async {
    entries = await _storage.loadEntries();
    favoritePromptIds = await _storage.loadFavoritePromptIds();
    counsellor = await _storage.loadCounsellor();
    shareRecords = await _storage.loadShareRecords();
    settings = await _storage.loadSettings();
    notifyListeners();
  }

  ShareTransport get transport => _shareTransport;
}
