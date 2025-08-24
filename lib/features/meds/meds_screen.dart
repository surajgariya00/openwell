
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class MedsScreen extends StatefulWidget {
  const MedsScreen({super.key});
  @override
  State<MedsScreen> createState() => _MedsScreenState();
}

class _MedsScreenState extends State<MedsScreen> {
  @override
  Widget build(BuildContext context) {
    final box = Hive.box('meds');
    final list = (box.get('list', defaultValue: []) as List).cast<Map>();

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (c,i) {
              final m = list[i];
              final times = (m['times'] as List).join(', ');
              return Card(child: ListTile(
                leading: const Icon(Icons.medical_services_outlined),
                title: Text('${m['name']} • ${m['dosage']}'),
                subtitle: Text('Times: $times'),
                trailing: IconButton(icon: const Icon(Icons.check_circle_outline), onPressed: () async {
                  final today = DateTime.now().toIso8601String().split('T').first;
                  final taken = List<String>.from(m['takenDates'] ?? []);
                  if (!taken.contains(today)) taken.add(today);
                  m['takenDates'] = taken;
                  list[i] = m;
                  await box.put('list', list);
                  if (mounted) setState((){});
                }),
              ));
            },
          ),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(onPressed: () async {
          await _addMedicationDialog(context);
          if (mounted) setState((){});
        }, icon: const Icon(Icons.add), label: const Text('Add medication'))
      ],
    );
  }

  Future<void> _addMedicationDialog(BuildContext context) async {
    final name = TextEditingController();
    final dosage = TextEditingController();
    final time = TextEditingController(text: '08:00');
    return showDialog(context: context, builder: (_) => AlertDialog(
      title: const Text('Add medication'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
        TextField(controller: dosage, decoration: const InputDecoration(labelText: 'Dosage')),
        TextField(controller: time, decoration: const InputDecoration(labelText: 'Time (HH:MM)')),
      ]),
      actions: [
        TextButton(onPressed: ()=> Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(onPressed: () async {
          final box = Hive.box('meds');
          final list = (box.get('list', defaultValue: []) as List).cast<Map>();
          list.add({'id': DateTime.now().millisecondsSinceEpoch.toString(), 'name': name.text, 'dosage': dosage.text, 'times': [time.text], 'takenDates': []});
          await box.put('list', list);
          if (context.mounted) Navigator.pop(context);
        }, child: const Text('Save')),
      ],
    ));
  }
}
