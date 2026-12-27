import 'enums.dart';

/// Records an explicit, single-entry share action (local demo or future remote).
class ShareRecord {
  const ShareRecord({
    required this.id,
    required this.entryId,
    required this.counsellorId,
    required this.counsellorName,
    required this.scope,
    required this.sharedPreviewText,
    required this.sharedAt,
    this.transportMode = 'local_demo',
    this.revokedAt,
  });

  final String id;
  final String entryId;
  final String counsellorId;
  final String counsellorName;
  final ShareScope scope;
  final String sharedPreviewText;
  final DateTime sharedAt;
  final String transportMode;
  final DateTime? revokedAt;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'entryId': entryId,
        'counsellorId': counsellorId,
        'counsellorName': counsellorName,
        'scope': scope.name,
        'sharedPreviewText': sharedPreviewText,
        'sharedAt': sharedAt.toIso8601String(),
        'transportMode': transportMode,
        'revokedAt': revokedAt?.toIso8601String(),
      };

  factory ShareRecord.fromJson(Map<String, dynamic> json) {
    return ShareRecord(
      id: json['id'] as String,
      entryId: json['entryId'] as String,
      counsellorId: json['counsellorId'] as String,
      counsellorName: json['counsellorName'] as String,
      scope: ShareScope.values.byName(json['scope'] as String),
      sharedPreviewText: json['sharedPreviewText'] as String,
      sharedAt: DateTime.parse(json['sharedAt'] as String),
      transportMode: json['transportMode'] as String? ?? 'local_demo',
      revokedAt: json['revokedAt'] != null ? DateTime.parse(json['revokedAt'] as String) : null,
    );
  }
}
