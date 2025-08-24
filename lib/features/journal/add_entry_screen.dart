
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});
  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  int score = 3;
  final textCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Journal Entry')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('How are you feeling today?'),
          Slider(min: 1, max: 5, divisions: 4, value: score.toDouble(), label: '$score', onChanged: (v)=> setState(()=> score = v.toInt())),
          TextField(controller: textCtrl, decoration: const InputDecoration(labelText: 'Write a few lines...'), maxLines: 5),
          const Spacer(),
          FilledButton.icon(onPressed: () async {
            final journal = Hive.box('journal');
            final list = (journal.get('list', defaultValue: []) as List).cast<Map>();
            final now = DateTime.now();
            final mood = ['Very Low','Low','Neutral','Good','Great'][score-1];
            list.add({'id': now.millisecondsSinceEpoch.toString(), 'date': now.toIso8601String(), 'mood': mood, 'moodScore': score, 'text': textCtrl.text});
            await journal.put('list', list);

            final moods = Hive.box('moods');
            final ml = (moods.get('list', defaultValue: []) as List).cast<Map>();
            ml.add({'date': now.toIso8601String(), 'score': score});
            await moods.put('list', ml);

            if (mounted) Navigator.pop(context);
          }, icon: const Icon(Icons.check), label: const Text('Save')),
        ]),
      ),
    );
  }
}
