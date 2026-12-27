import 'package:flutter/material.dart';

/// Persisted local preferences and optional PIN lock metadata.
class AppSettings {
  const AppSettings({
    this.studentDisplayName = 'Aarav Mehta (Demo)',
    this.themeMode = ThemeMode.system,
    this.pinEnabled = false,
    this.pinSalt,
    this.pinHash,
    this.seedInitialized = false,
  });

  final String studentDisplayName;
  final ThemeMode themeMode;
  final bool pinEnabled;
  final String? pinSalt;
  final String? pinHash;
  final bool seedInitialized;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'studentDisplayName': studentDisplayName,
        'themeMode': themeMode.name,
        'pinEnabled': pinEnabled,
        'pinSalt': pinSalt,
        'pinHash': pinHash,
        'seedInitialized': seedInitialized,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      studentDisplayName: json['studentDisplayName'] as String? ?? 'Aarav Mehta (Demo)',
      themeMode: ThemeMode.values.byName(json['themeMode'] as String? ?? 'system'),
      pinEnabled: json['pinEnabled'] as bool? ?? false,
      pinSalt: json['pinSalt'] as String?,
      pinHash: json['pinHash'] as String?,
      seedInitialized: json['seedInitialized'] as bool? ?? false,
    );
  }
}
