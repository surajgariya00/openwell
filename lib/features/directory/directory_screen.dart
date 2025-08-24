
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

class DirectoryScreen extends StatefulWidget {
  final String? searchQuery;
  const DirectoryScreen({super.key, this.searchQuery});

  @override
  State<DirectoryScreen> createState() => _DirectoryScreenState();
}

class _DirectoryScreenState extends State<DirectoryScreen> {
  String q = '';
  @override
  void initState() {
    super.initState();
    q = widget.searchQuery ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final list = (Hive.box('doctors').get('list', defaultValue: []) as List).cast<Map>();
    final filtered = list.where((d) => d['name'].toString().toLowerCase().contains(q.toLowerCase()) || d['specialty'].toString().toLowerCase().contains(q.toLowerCase())).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search doctors or specialties'),
          controller: TextEditingController(text: q),
          onChanged: (v) => setState(()=> q=v),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 1, childAspectRatio: 3.5),
            itemCount: filtered.length,
            itemBuilder: (c,i) {
              final d = filtered[i];
              return Card(
                child: InkWell(
                  onTap: () => context.go('/doctor/${d['id']}'),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(children: [
                      ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(d['imageUrl'], width: 100, height: 100, fit: BoxFit.cover)),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(d['name'], style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(d['specialty']),
                        const SizedBox(height: 6),
                        Row(children: [
                          Icon(Icons.star_rounded, color: Colors.amber.shade700, size: 20),
                          const SizedBox(width: 4),
                          Text('${d['rating']} • ${(d['languages'] as List).join(', ')}')
                        ]),
                      ])),
                      FilledButton.icon(onPressed: ()=> context.go('/book/${d['id']}'), icon: const Icon(Icons.video_call_outlined), label: const Text('Book'))
                    ]),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
