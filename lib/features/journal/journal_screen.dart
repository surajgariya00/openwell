
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final list = (Hive.box('journal').get('list', defaultValue: []) as List).cast<Map>();
    list.sort((a,b)=> DateTime.parse(b['date']).compareTo(DateTime.parse(a['date'])));

    final moods = (Hive.box('moods').get('list', defaultValue: []) as List).cast<Map>();
    moods.sort((a,b)=> DateTime.parse(a['date']).compareTo(DateTime.parse(b['date'])));
    final spots = moods.take(14).toList().asMap().entries.map((e)=> FlSpot(e.key.toDouble(), (e.value['score'] as num).toDouble())).toList();

    return Column(
      children: [
        Card(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.show_chart), const SizedBox(width: 8),
              Text('Mood over time', style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              TextButton(onPressed: ()=> context.go('/journal/add'), child: const Text('Add entry'))
            ]),
            const SizedBox(height: 12),
            SizedBox(height: 220, child: LineChart(LineChartData(
              minY: 1, maxY: 5,
              gridData: const FlGridData(show: true),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: true),
              lineBarsData: [LineChartBarData(spots: spots, isCurved: true, dotData: const FlDotData(show: false))],
            ))),
          ]),
        )),
        const SizedBox(height: 12),
        Expanded(child: ListView.separated(
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (c,i) {
            final e = list[i];
            return Card(child: ListTile(
              leading: const Icon(Icons.menu_book_outlined),
              title: Text(DateFormat('EEE, dd MMM yyyy').format(DateTime.parse(e['date']))),
              subtitle: Text('${e['mood']} • ${e['text']}'),
            ));
          },
        )),
      ],
    );
  }
}
