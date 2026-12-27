import 'package:flutter/material.dart';

import '../models/counsellor_profile.dart';
import '../models/enums.dart';
import '../models/journal_entry.dart';

/// Mandatory review and explicit consent modal before local demo sharing.
class ShareConsentSheet extends StatefulWidget {
  const ShareConsentSheet({
    super.key,
    required this.entry,
    required this.counsellor,
    required this.onConfirmShare,
  });

  final JournalEntry entry;
  final CounsellorProfile counsellor;
  final void Function(ShareScope scope, String previewText) onConfirmShare;

  @override
  State<ShareConsentSheet> createState() => _ShareConsentSheetState();
}

class _ShareConsentSheetState extends State<ShareConsentSheet> {
  ShareScope _scope = ShareScope.summaryOnly;
  bool _consented = false;
  late final TextEditingController _summaryController;

  @override
  void initState() {
    super.initState();
    _summaryController = TextEditingController(
      text: 'Summary: ${widget.entry.title}',
    );
  }

  @override
  void dispose() {
    _summaryController.dispose();
    super.dispose();
  }

  String get _previewText {
    if (_scope == ShareScope.fullEntry) {
      return '${widget.entry.title}\n\n${widget.entry.body}';
    }
    return _summaryController.text.trim();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Review Before Sharing', style: textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              'Demo mode — stored locally only; no message is sent over the network. Recipient: ${widget.counsellor.displayName}',
              style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            SegmentedButton<ShareScope>(
              segments: const <ButtonSegment<ShareScope>>[
                ButtonSegment<ShareScope>(
                  value: ShareScope.summaryOnly,
                  label: Text('Short Summary'),
                ),
                ButtonSegment<ShareScope>(
                  value: ShareScope.fullEntry,
                  label: Text('Full Entry'),
                ),
              ],
              selected: <ShareScope>{_scope},
              onSelectionChanged: (Set<ShareScope> selection) {
                setState(() => _scope = selection.first);
              },
            ),
            const SizedBox(height: 14),
            if (_scope == ShareScope.summaryOnly)
              TextField(
                controller: _summaryController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Summary to share',
                ),
                onChanged: (_) => setState(() {}),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(_previewText, style: textTheme.bodyMedium),
              ),
            const SizedBox(height: 12),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _consented,
              onChanged: (bool? value) =>
                  setState(() => _consented = value ?? false),
              title: const Text(
                'I explicitly choose to share this single entry in demo mode.',
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _consented && _previewText.isNotEmpty
                    ? () {
                        widget.onConfirmShare(_scope, _previewText);
                        Navigator.of(context).pop();
                      }
                    : null,
                child: const Text('Confirm Demo Share'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
