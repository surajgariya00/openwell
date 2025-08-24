
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final audit = (Hive.box('audit').get('list', defaultValue: []) as List).cast<Map>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Admin Center', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        const Text('This area is a demo for role-based admin features (local-only).'),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Audit log', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              ...audit.map((e)=> ListTile(
                leading: const Icon(Icons.history),
                title: Text(e['action']),
                subtitle: Text('${e['actor']} • ${e['time']}'),
              ))
            ]),
          ),
        )
      ],
    );
  }
}
