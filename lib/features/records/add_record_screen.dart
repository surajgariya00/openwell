
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AddRecordScreen extends StatefulWidget {
  const AddRecordScreen({super.key});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final title = TextEditingController();
  final image = TextEditingController(text: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1200&auto=format&fit=crop');
  final notes = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Record')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: title, decoration: const InputDecoration(labelText: 'Title')),
          TextField(controller: image, decoration: const InputDecoration(labelText: 'Image URL (online)')),
          TextField(controller: notes, decoration: const InputDecoration(labelText: 'Notes'), maxLines: 4),
          const Spacer(),
          FilledButton.icon(onPressed: () async {
            final box = Hive.box('records');
            final list = (box.get('list', defaultValue: []) as List).cast<Map>();
            final now = DateTime.now();
            list.add({'id': now.millisecondsSinceEpoch.toString(), 'title': title.text, 'date': now.toIso8601String(), 'imageUrl': image.text, 'notes': notes.text});
            await box.put('list', list);
            if (mounted) Navigator.pop(context);
          }, icon: const Icon(Icons.save), label: const Text('Save'))
        ]),
      ),
    );
  }
}
