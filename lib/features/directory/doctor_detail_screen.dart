
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

class DoctorDetailScreen extends StatelessWidget {
  final String id;
  const DoctorDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final list = (Hive.box('doctors').get('list', defaultValue: []) as List).cast<Map>();
    final doc = list.firstWhere((e)=> e['id'] == id);

    return Scaffold(
      appBar: AppBar(title: Text(doc['name'])),
      body: ListView(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(doc['imageUrl'], height: 240, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(doc['specialty'], style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(doc['bio']),
              const SizedBox(height: 8),
              Wrap(spacing: 8, children: [(doc['languages'] as List).map<Widget>((l)=> Chip(label: Text(l))).toList(),].expand((e)=> e).toList()),
              const SizedBox(height: 12),
              FilledButton.icon(onPressed: ()=> context.go('/book/${doc['id']}'), icon: const Icon(Icons.video_call_outlined), label: const Text('Book video consult')),
            ]),
          )
        ],
      ),
    );
  }
}
