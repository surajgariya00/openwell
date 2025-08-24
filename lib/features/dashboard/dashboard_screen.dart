
import 'package:collection/collection.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Hive.box('user');
    final name = (user.get('name') ?? 'Guest') as String;
    final appts = ((Hive.box('appointments').get('list', defaultValue: []) as List).cast<Map>())..sort((a,b)=> DateTime.parse(a['time']).compareTo(DateTime.parse(b['time'])));
    final nextAppt = appts.firstWhereOrNull((a) => DateTime.parse(a['time']).isAfter(DateTime.now()));

    final moods = (Hive.box('moods').get('list', defaultValue: []) as List).cast<Map>();
    moods.sort((a,b)=>DateTime.parse(a['date']).compareTo(DateTime.parse(b['date'])));
    final spots = moods.take(14).toList().asMap().entries.map((e)=> FlSpot(e.key.toDouble(), (e.value['score'] as num).toDouble())).toList();

    return ListView(
      children: [
        Row(
          children: [
            Expanded(child: _StatCard(
              title: 'Welcome, $name',
              subtitle: 'Your wellness at a glance',
              leading: Icons.spa_outlined,
            )),
            const SizedBox(width: 12),
            Expanded(child: _StatCard(
              title: 'Next appointment',
              subtitle: nextAppt == null ? 'None scheduled' : '${nextAppt['doctorName']} • ${DateFormat('EEE, dd MMM hh:mm a').format(DateTime.parse(nextAppt['time']))}',
              leading: Icons.event_available_outlined,
              onTap: () => context.go('/appointments'),
            )),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Icon(Icons.show_chart),
                        const SizedBox(width: 8),
                        Text('Mood trend', style: Theme.of(context).textTheme.titleLarge),
                        const Spacer(),
                        TextButton(onPressed: ()=> context.go('/journal'), child: const Text('Open journal')),
                      ]),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 220,
                        child: LineChart(LineChartData(
                          minY: 1, maxY: 5,
                          gridData: const FlGridData(show: true),
                          titlesData: const FlTitlesData(show: false),
                          borderData: FlBorderData(show: true),
                          lineBarsData: [LineChartBarData(spots: spots, isCurved: true, dotData: const FlDotData(show: false))],
                        )),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Icon(Icons.tips_and_updates_outlined),
                        const SizedBox(width: 8),
                        Text('Tips', style: Theme.of(context).textTheme.titleLarge),
                      ]),
                      const SizedBox(height: 8),
                      const Text('Consistency beats intensity: small habits like a 10-min walk and regular sleep make a big difference.'),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network('https://images.unsplash.com/photo-1506126613408-eca07ce68773?q=80&w=1200&auto=format&fit=crop', height: 120, width: double.infinity, fit: BoxFit.cover),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8, runSpacing: 8,
              children: [
                _Quick('Book doctor', Icons.video_call_outlined, '/directory'),
                _Quick('Log mood', Icons.mood_outlined, '/journal'),
                _Quick('Add record', Icons.upload_file_outlined, '/records/add'),
                _Quick('Add medication', Icons.medication_outlined, '/meds'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Quick extends StatelessWidget {
  final String label; final IconData icon; final String route;
  const _Quick(this.label, this.icon, this.route);
  @override
  Widget build(BuildContext context) {
    return ActionChip(avatar: Icon(icon), label: Text(label), onPressed: ()=> GoRouter.of(context).go(route));
  }
}

class _StatCard extends StatelessWidget {
  final String title; final String subtitle; final IconData leading; final VoidCallback? onTap;
  const _StatCard({required this.title, required this.subtitle, required this.leading, this.onTap});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(leading, size: 28),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(subtitle),
            ])),
          ]),
        ),
      ),
    );
  }
}
