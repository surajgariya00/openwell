
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Welcome', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 12),
                  Text('Create a local profile to continue.', style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 20),
                  TextField(controller: ctrl, decoration: const InputDecoration(labelText: 'Your name'),),
                  const SizedBox(height: 16),
                  FilledButton.icon(onPressed: () async {
                    final user = Hive.box('user');
                    await user.put('name', ctrl.text.trim().isEmpty ? 'Guest' : ctrl.text.trim());
                    if (mounted) context.go('/');
                  }, icon: const Icon(Icons.login), label: const Text('Continue')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
