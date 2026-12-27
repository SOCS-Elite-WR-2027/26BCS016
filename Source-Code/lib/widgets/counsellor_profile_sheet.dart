import 'package:flutter/material.dart';

/// Modal sheet to view, edit, or remove the local fictional counsellor contact.
class CounsellorProfileSheet extends StatelessWidget {
  const CounsellorProfileSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Text('Counsellor Profile (Fictional Demo Contact)'),
    );
  }
}
