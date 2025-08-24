
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String theme = 'system';

  @override
  void initState() {
    super.initState();
    theme = Hive.box('user').get('theme', defaultValue: 'system');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Card(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Appearance', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'light', label: Text('Light'), icon: Icon(Icons.light_mode_outlined)),
                ButtonSegment(value: 'dark', label: Text('Dark'), icon: Icon(Icons.dark_mode_outlined)),
                ButtonSegment(value: 'system', label: Text('System'), icon: Icon(Icons.phone_iphone_outlined)),
              ],
              selected: {theme},
              onSelectionChanged: (s) async {
                final v = s.first;
                setState(()=> theme = v);
                await Hive.box('user').put('theme', v);
                if (mounted) setState(() {});
              },
            ),
          ]),
        )),
        Card(child: ListTile(
          leading: const Icon(Icons.refresh_outlined),
          title: const Text('Reset local data'),
          onTap: () async {
            await Hive.box('user').clear();
            await Hive.box('doctors').clear();
            await Hive.box('appointments').clear();
            await Hive.box('meds').clear();
            await Hive.box('journal').clear();
            await Hive.box('moods').clear();
            await Hive.box('records').clear();
            await Hive.box('audit').clear();
            if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Data cleared. Restart the app.')));
          },
        ))
      ],
    );
  }
}
