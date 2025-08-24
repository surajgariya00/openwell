
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class BookAppointmentScreen extends StatefulWidget {
  final String doctorId;
  const BookAppointmentScreen({super.key, required this.doctorId});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  DateTime dateTime = DateTime.now().add(const Duration(days: 1, hours: 1));
  String mode = 'video';
  final notes = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final docs = (Hive.box('doctors').get('list', defaultValue: []) as List).cast<Map>();
    final doc = docs.firstWhere((e) => e['id'] == widget.doctorId);
    return Scaffold(
      appBar: AppBar(title: const Text('Book Appointment')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(backgroundImage: NetworkImage(doc['imageUrl'])),
                  title: Text(doc['name']),
                  subtitle: Text(doc['specialty']),
                ),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: OutlinedButton.icon(onPressed: _pickDate, icon: const Icon(Icons.calendar_today_outlined), label: Text(DateFormat('EEE, dd MMM').format(dateTime)))),
                  const SizedBox(width: 8),
                  Expanded(child: OutlinedButton.icon(onPressed: _pickTime, icon: const Icon(Icons.access_time), label: Text(DateFormat('hh:mm a').format(dateTime)))),
                ]),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'video', icon: Icon(Icons.video_call_outlined), label: Text('Video')),
                    ButtonSegment(value: 'in-person', icon: Icon(Icons.place_outlined), label: Text('In person')),
                  ],
                  selected: {mode},
                  onSelectionChanged: (s) => setState(()=> mode = s.first),
                ),
                const SizedBox(height: 12),
                TextField(controller: notes, decoration: const InputDecoration(labelText: 'Notes (optional)')),
                const Spacer(),
                FilledButton.icon(onPressed: () async {
                  final box = Hive.box('appointments');
                  final list = (box.get('list', defaultValue: []) as List).cast<Map>();
                  list.add({'id': DateTime.now().millisecondsSinceEpoch.toString(), 'doctorId': doc['id'], 'doctorName': doc['name'], 'time': dateTime.toIso8601String(), 'mode': mode, 'notes': notes.text});
                  await box.put('list', list);
                  if (mounted) context.go('/appointments');
                }, icon: const Icon(Icons.check_circle_outline), label: const Text('Confirm')),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)), initialDate: dateTime);
    if (d != null) setState(()=> dateTime = DateTime(d.year, d.month, d.day, dateTime.hour, dateTime.minute));
  }
  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(dateTime));
    if (t != null) setState(()=> dateTime = DateTime(dateTime.year, dateTime.month, dateTime.day, t.hour, t.minute));
  }
}
