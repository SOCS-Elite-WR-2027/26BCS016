import 'package:flutter/material.dart';

import '../data/demo_seed_data.dart';
import '../widgets/insights_summary_card.dart';

/// Settings, privacy controls, theme mode, and navigation to guided prompts/support.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
    required this.totalEntries,
    required this.sharedCount,
    this.pinEnabled = false,
    this.onTogglePin,
    this.onOpenPrompts,
    this.onOpenCounsellorDashboard,
    this.onReloadDemoData,
    this.onClearAllData,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final int totalEntries;
  final int sharedCount;
  final bool pinEnabled;
  final ValueChanged<bool>? onTogglePin;
  final VoidCallback? onOpenPrompts;
  final VoidCallback? onOpenCounsellorDashboard;
  final VoidCallback? onReloadDemoData;
  final VoidCallback? onClearAllData;

  void _showSupportDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Support & Immediate Help'),
        content: const Text(
          'ConfideCircle is a private reflective journal and is not a live crisis monitoring service.\n\n'
          'If you feel overwhelmed or unsafe, please reach out to a trusted adult, school counsellor, or local support helpline.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const counsellor = DemoSeedData.demoCounsellor;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: <Widget>[
          InsightsSummaryCard(
            totalEntries: totalEntries,
            sharedCount: sharedCount,
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Appearance'),
                  subtitle: Text(
                    themeMode == ThemeMode.dark ? 'Calm Dark' : 'Soft Light',
                  ),
                  trailing: SegmentedButton<ThemeMode>(
                    showSelectedIcon: false,
                    segments: const <ButtonSegment<ThemeMode>>[
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_outlined, size: 18),
                      ),
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_outlined, size: 18),
                      ),
                    ],
                    selected: <ThemeMode>{
                      themeMode == ThemeMode.dark ? ThemeMode.dark : ThemeMode.light,
                    },
                    onSelectionChanged: (Set<ThemeMode> selection) {
                      onThemeModeChanged(selection.first);
                    },
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.lock_outline_rounded),
                  title: const Text('Local Privacy Lock'),
                  subtitle: const Text('Require confirmation before viewing'),
                  value: pinEnabled,
                  onChanged: onTogglePin,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.lightbulb_outline_rounded),
                  title: const Text('Guided Writing Prompts'),
                  subtitle: const Text('Browse Studies, Friends & Family prompts'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: onOpenPrompts,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.support_agent_rounded),
                  title: Text(counsellor.displayName),
                  subtitle: const Text('Open Counsellor Dashboard (shared entries only)'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: onOpenCounsellorDashboard,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.favorite_border_rounded),
                  title: const Text('Support & Immediate Help'),
                  subtitle: const Text('Non-emergency disclaimer and guidance'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showSupportDialog(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.refresh_rounded),
                  title: const Text('Reload Demo Entries'),
                  subtitle: const Text('Restore fictional sample reflections'),
                  onTap: onReloadDemoData,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.delete_outline_rounded,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  title: Text(
                    'Clear All Local Data',
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                  onTap: onClearAllData,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
