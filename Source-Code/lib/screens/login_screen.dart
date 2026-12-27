import 'package:flutter/material.dart';

import '../data/demo_seed_data.dart';

/// Role selected on the login screen.
enum UserRole { student, counsellor }

/// Student and Counsellor login screen using fictional offline demo accounts.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.onLoginSuccess,
  });

  final ValueChanged<UserRole> onLoginSuccess;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  UserRole _selectedRole = UserRole.student;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passcodeController = TextEditingController();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _fillDemoCredentials(_selectedRole);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passcodeController.dispose();
    super.dispose();
  }

  void _fillDemoCredentials(UserRole role) {
    if (role == UserRole.student) {
      _emailController.text = DemoSeedData.studentDemoEmail;
      _passcodeController.text = DemoSeedData.studentDemoPasscode;
    } else {
      _emailController.text = DemoSeedData.demoCounsellor.email;
      _passcodeController.text = DemoSeedData.counsellorDemoPasscode;
    }
    _errorText = null;
  }

  void _submit() {
    final email = _emailController.text.trim().toLowerCase();
    final passcode = _passcodeController.text.trim();

    final expectedEmail = _selectedRole == UserRole.student
        ? DemoSeedData.studentDemoEmail
        : DemoSeedData.demoCounsellor.email;
    final expectedPasscode = _selectedRole == UserRole.student
        ? DemoSeedData.studentDemoPasscode
        : DemoSeedData.counsellorDemoPasscode;

    if (email == expectedEmail.toLowerCase() && passcode == expectedPasscode) {
      setState(() => _errorText = null);
      widget.onLoginSuccess(_selectedRole);
      return;
    }

    setState(() {
      _errorText =
          'Invalid demo credentials. Use the quick demo fill or check the demo account details below.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Icon(
                    Icons.spa_outlined,
                    size: 44,
                    color: scheme.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'ConfideCircle',
                    style: textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Private student reflections & explicit counsellor sharing',
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // Offline demo notice
                  Card(
                    color: scheme.primaryContainer.withValues(alpha: 0.35),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        'Offline Demo Mode: No backend server is connected. Fictional demo accounts are pre-configured below.',
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Role switcher
                  SegmentedButton<UserRole>(
                    segments: const <ButtonSegment<UserRole>>[
                      ButtonSegment<UserRole>(
                        value: UserRole.student,
                        icon: Icon(Icons.person_outline_rounded),
                        label: Text('Student'),
                      ),
                      ButtonSegment<UserRole>(
                        value: UserRole.counsellor,
                        icon: Icon(Icons.support_agent_rounded),
                        label: Text('Counsellor'),
                      ),
                    ],
                    selected: <UserRole>{_selectedRole},
                    onSelectionChanged: (Set<UserRole> selection) {
                      setState(() {
                        _selectedRole = selection.first;
                        _fillDemoCredentials(_selectedRole);
                      });
                    },
                  ),
                  const SizedBox(height: 18),

                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.mail_outline_rounded),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _passcodeController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Demo Passcode',
                      prefixIcon: Icon(Icons.lock_outline_rounded),
                    ),
                  ),
                  if (_errorText != null) ...<Widget>[
                    const SizedBox(height: 10),
                    Text(
                      _errorText!,
                      style: textTheme.bodySmall?.copyWith(color: scheme.error),
                    ),
                  ],
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: _submit,
                    child: Text(
                      _selectedRole == UserRole.student
                          ? 'Sign In as Student (Demo)'
                          : 'Sign In as Counsellor (Demo)',
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Fictional credentials reference card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Fictional Demo Credentials',
                            style: textTheme.labelLarge,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Student: ${DemoSeedData.studentDemoEmail} (PIN: ${DemoSeedData.studentDemoPasscode})',
                            style: textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Counsellor: ${DemoSeedData.demoCounsellor.email} (PIN: ${DemoSeedData.counsellorDemoPasscode})',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
