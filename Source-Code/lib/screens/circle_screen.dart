import 'package:flutter/material.dart';

import '../data/demo_seed_data.dart';
import '../widgets/insights_summary_card.dart';

/// Counsellor profile, on-device insights, and calm privacy/theme settings.
class CircleScreen extends StatelessWidget {
  const CircleScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    const counsellor = DemoSeedData.demoCounsellor;

    return Scaffold(
      appBar: AppBar(title: const Text('Circle & Privacy')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: <Widget>[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: scheme.primaryContainer,
                        foregroundColor: scheme.onPrimaryContainer,
                        child: const Icon(Icons.support_agent_rounded),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(counsellor.displayName, style: textTheme.titleMedium),
                            Text(counsellor.role, style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(counsellor.availability, style: textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  Text(
                    'Sharing is always off by default. You review and confirm each entry individually.',
                    style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          InsightsSummaryCard(
            totalEntries: DemoSeedData.sampleEntries().length,
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Appearance'),
                  subtitle: Text(
                    themeMode == ThemeMode.dark
                        ? 'Calm Dark'
                        : themeMode == ThemeMode.light
                            ? 'Soft Light'
                            : 'Follow System',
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
                const ListTile(
                  leading: Icon(Icons.lock_outline_rounded),
                  title: Text('4-Digit Local PIN Lock'),
                  subtitle: Text('Protect casual access on this device'),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.favorite_border_rounded),
                  title: Text('Support & Immediate Help'),
                  subtitle: Text('ConfideCircle is a private journal, not live monitoring'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
