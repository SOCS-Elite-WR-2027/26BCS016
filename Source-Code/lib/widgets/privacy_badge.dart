import 'package:flutter/material.dart';

/// Subtle badge distinguishing Private entries from locally Demo Shared entries.
class PrivacyBadge extends StatelessWidget {
  const PrivacyBadge({super.key, required this.isShared});

  final bool isShared;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = isShared
        ? scheme.tertiaryContainer.withValues(alpha: 0.7)
        : scheme.primaryContainer.withValues(alpha: 0.65);
    final fg = isShared ? scheme.onTertiaryContainer : scheme.onPrimaryContainer;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            isShared ? Icons.verified_user_outlined : Icons.lock_outline_rounded,
            size: 14,
            color: fg,
          ),
          const SizedBox(width: 5),
          Text(
            isShared ? 'Demo Shared' : 'Private',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
