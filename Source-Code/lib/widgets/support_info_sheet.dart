import 'package:flutter/material.dart';

/// Plain-language non-emergency disclaimer and helpline guidance sheet.
class SupportInfoSheet extends StatelessWidget {
  const SupportInfoSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Text('Support & Immediate Help (Not Live Monitoring)'),
    );
  }
}
