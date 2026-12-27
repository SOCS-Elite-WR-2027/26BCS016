import 'package:flutter/material.dart';

/// Optional 4-digit local PIN lock gate.
class PinLockScreen extends StatelessWidget {
  const PinLockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unlock Journal')),
      body: const Center(child: Text('Enter 4-Digit PIN')),
    );
  }
}
