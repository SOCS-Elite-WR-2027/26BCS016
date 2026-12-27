import 'package:flutter/material.dart';

import 'data/demo_seed_data.dart';
import 'models/enums.dart';
import 'models/journal_entry.dart';
import 'models/share_record.dart';
import 'models/writing_prompt.dart';
import 'theme/app_theme.dart';
import 'screens/counsellor_dashboard_screen.dart';
import 'screens/entry_detail_screen.dart';
import 'screens/entry_editor_screen.dart';
import 'screens/home_screen.dart';
import 'screens/journal_screen.dart';
import 'screens/prompts_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/shared_entries_screen.dart';

/// Root Material 3 application shell connecting Home, Journal, Shared Entries, and Settings.
class ConfideCircleApp extends StatefulWidget {
  const ConfideCircleApp({super.key});

  @override
  State<ConfideCircleApp> createState() => _ConfideCircleAppState();
}

class _ConfideCircleAppState extends State<ConfideCircleApp> {
  int _selectedIndex = 0;
  ThemeMode _themeMode = ThemeMode.light;
  bool _pinEnabled = false;
  late List<JournalEntry> _entries;
  List<ShareRecord> _shareRecords = <ShareRecord>[];

  @override
  void initState() {
    super.initState();
    _entries = DemoSeedData.sampleEntries();
  }

  bool _isEntryShared(String entryId) {
    return _shareRecords.any((ShareRecord r) => r.entryId == entryId);
  }

  Future<void> _openEditor(
    BuildContext navContext, {
    JournalEntry? existingEntry,
    JournalCategory? category,
    WritingPrompt? prompt,
  }) async {
    final saved = await Navigator.of(navContext).push<JournalEntry>(
      MaterialPageRoute<JournalEntry>(
        builder: (_) => EntryEditorScreen(
          existingEntry: existingEntry,
          initialCategory: category,
          prompt: prompt,
        ),
      ),
    );

    if (saved == null || !navContext.mounted) return;

    setState(() {
      final index = _entries.indexWhere((JournalEntry e) => e.id == saved.id);
      if (index >= 0) {
        _entries[index] = saved;
      } else {
        _entries = <JournalEntry>[saved, ..._entries];
      }
    });

    ScaffoldMessenger.of(navContext).showSnackBar(
      const SnackBar(content: Text('Saved privately on this device')),
    );
  }

  void _openDetail(BuildContext navContext, JournalEntry entry) {
    Navigator.of(navContext).push<void>(
      MaterialPageRoute<void>(
        builder: (BuildContext detailContext) => EntryDetailScreen(
          entry: entry,
          counsellor: DemoSeedData.demoCounsellor,
          isShared: _isEntryShared(entry.id),
          onEdit: () async {
            Navigator.of(detailContext).pop();
            await _openEditor(navContext, existingEntry: entry);
          },
          onDelete: () {
            setState(() {
              _entries.removeWhere((JournalEntry e) => e.id == entry.id);
              _shareRecords.removeWhere((ShareRecord r) => r.entryId == entry.id);
            });
            Navigator.of(detailContext).pop();
            ScaffoldMessenger.of(navContext).showSnackBar(
              const SnackBar(content: Text('Entry deleted from device')),
            );
          },
          onShare: (ShareScope scope, String previewText) {
            final now = DateTime.now();
            setState(() {
              _shareRecords = <ShareRecord>[
                ShareRecord(
                  id: 'share_${now.microsecondsSinceEpoch}',
                  entryId: entry.id,
                  counsellorId: DemoSeedData.demoCounsellor.id,
                  counsellorName: DemoSeedData.demoCounsellor.displayName,
                  scope: scope,
                  sharedPreviewText: previewText,
                  sharedAt: now,
                ),
                ..._shareRecords,
              ];
            });
            Navigator.of(detailContext).pop();
            ScaffoldMessenger.of(navContext).showSnackBar(
              const SnackBar(content: Text('Shared locally in Demo Mode')),
            );
          },
        ),
      ),
    );
  }

  void _openPrompts(BuildContext navContext) {
    Navigator.of(navContext).push<void>(
      MaterialPageRoute<void>(
        builder: (BuildContext promptsContext) => PromptsScreen(
          onWriteWithPrompt: (WritingPrompt prompt) {
            Navigator.of(promptsContext).pop();
            _openEditor(navContext, prompt: prompt);
          },
        ),
      ),
    );
  }

  void _openCounsellorDashboard(BuildContext navContext) {
    Navigator.of(navContext).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => CounsellorDashboardScreen(
          counsellor: DemoSeedData.demoCounsellor,
          entries: _entries,
          shareRecords: _shareRecords,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ConfideCircle',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: Builder(
        builder: (BuildContext navContext) {
          final tabs = <Widget>[
            HomeScreen(
              entries: _entries,
              sharedEntryIds: _shareRecords.map((ShareRecord r) => r.entryId).toSet(),
              pinEnabled: _pinEnabled,
              onNewEntry: () => _openEditor(navContext),
              onStartWriting: (JournalCategory cat) =>
                  _openEditor(navContext, category: cat),
              onWriteWithPrompt: (WritingPrompt prompt) =>
                  _openEditor(navContext, prompt: prompt),
              onOpenEntry: (JournalEntry entry) =>
                  _openDetail(navContext, entry),
              onOpenJournal: () => setState(() => _selectedIndex = 1),
              onOpenPrompts: () => _openPrompts(navContext),
              onOpenCircle: () => setState(() => _selectedIndex = 3),
            ),
            JournalScreen(
              entries: _entries,
              sharedEntryIds: _shareRecords.map((ShareRecord r) => r.entryId).toSet(),
              onNewEntry: () => _openEditor(navContext),
              onOpenEntry: (JournalEntry entry) =>
                  _openDetail(navContext, entry),
            ),
            SharedEntriesScreen(
              entries: _entries,
              shareRecords: _shareRecords,
              counsellor: DemoSeedData.demoCounsellor,
              onOpenEntry: (JournalEntry entry) =>
                  _openDetail(navContext, entry),
              onRevokeShare: (ShareRecord record) {
                setState(() {
                  _shareRecords.removeWhere((ShareRecord r) => r.id == record.id);
                });
                ScaffoldMessenger.of(navContext).showSnackBar(
                  const SnackBar(content: Text('Local share revoked — entry is Private')),
                );
              },
              onOpenJournal: () => setState(() => _selectedIndex = 1),
              onOpenCounsellorDashboard: () =>
                  _openCounsellorDashboard(navContext),
            ),
            SettingsScreen(
              themeMode: _themeMode,
              onThemeModeChanged: (ThemeMode mode) =>
                  setState(() => _themeMode = mode),
              totalEntries: _entries.length,
              sharedCount: _shareRecords.length,
              pinEnabled: _pinEnabled,
              onTogglePin: (bool enabled) =>
                  setState(() => _pinEnabled = enabled),
              onOpenPrompts: () => _openPrompts(navContext),
              onOpenCounsellorDashboard: () =>
                  _openCounsellorDashboard(navContext),
              onReloadDemoData: () {
                setState(() {
                  _entries = DemoSeedData.sampleEntries();
                  _shareRecords = <ShareRecord>[];
                });
                ScaffoldMessenger.of(navContext).showSnackBar(
                  const SnackBar(content: Text('Demo entries reloaded')),
                );
              },
              onClearAllData: () {
                setState(() {
                  _entries = <JournalEntry>[];
                  _shareRecords = <ShareRecord>[];
                });
                ScaffoldMessenger.of(navContext).showSnackBar(
                  const SnackBar(content: Text('All local entries cleared')),
                );
              },
            ),
          ];

          return Scaffold(
            body: tabs[_selectedIndex],
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (int index) {
                setState(() => _selectedIndex = index);
              },
              destinations: const <NavigationDestination>[
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.book_outlined),
                  selectedIcon: Icon(Icons.book_rounded),
                  label: 'Journal',
                ),
                NavigationDestination(
                  icon: Icon(Icons.share_outlined),
                  selectedIcon: Icon(Icons.share_rounded),
                  label: 'Shared',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings_rounded),
                  label: 'Settings',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
