import '../models/counsellor_profile.dart';
import '../models/enums.dart';
import '../models/journal_entry.dart';
import '../models/share_record.dart';

/// Abstract transport boundary for sharing a single journal entry with a counsellor.
abstract class ShareTransport {
  Future<ShareRecord> shareEntry({
    required JournalEntry entry,
    required CounsellorProfile counsellor,
    required ShareScope scope,
    required String previewText,
  });

  Future<void> revokeShare(ShareRecord record);
}

/// Offline demo implementation that records shares locally without network calls.
class LocalDemoShareTransport implements ShareTransport {
  @override
  Future<ShareRecord> shareEntry({
    required JournalEntry entry,
    required CounsellorProfile counsellor,
    required ShareScope scope,
    required String previewText,
  }) async {
    final now = DateTime.now();
    return ShareRecord(
      id: 'share_${now.microsecondsSinceEpoch}',
      entryId: entry.id,
      counsellorId: counsellor.id,
      counsellorName: counsellor.displayName,
      scope: scope,
      sharedPreviewText: previewText,
      sharedAt: now,
      transportMode: 'local_demo',
    );
  }

  @override
  Future<void> revokeShare(ShareRecord record) async {
    // Local demo revocation removes the record from on-device storage only.
  }
}
