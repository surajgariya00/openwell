
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});
  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  @override
  Widget build(BuildContext context) {
    final box = Hive.box('appointments');
    final list = (box.get('list', defaultValue: []) as List).cast<Map>();
    list.sort((a,b)=> DateTime.parse(a['time']).compareTo(DateTime.parse(b['time'])));

    return ListView.separated(
      itemCount: list.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final a = list[i];
        final dt = DateTime.parse(a['time']);
        return Card(child: ListTile(
          leading: const Icon(Icons.event_outlined),
          title: Text(a['doctorName']),
          subtitle: Text('${DateFormat('EEE, dd MMM yyyy • hh:mm a').format(dt)} • ${a['mode']}'),
          trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () async {
            list.removeAt(i);
            await box.put('list', list);
            if (mounted) setState((){});
          }),
        ));
      },
    );
  }
}
