
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class RecordsScreen extends StatelessWidget {
  const RecordsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final list = (Hive.box('records').get('list', defaultValue: []) as List).cast<Map>();
    list.sort((a,b)=> DateTime.parse(b['date']).compareTo(DateTime.parse(a['date'])));
    return ListView.separated(
      itemCount: list.length,
      padding: const EdgeInsets.only(bottom: 80),
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (c,i) {
        final r = list[i];
        return Card(child: ListTile(
          leading: ClipRRect(borderRadius: BorderRadius.circular(6), child: Image.network(r['imageUrl'], width: 60, height: 60, fit: BoxFit.cover)),
          title: Text(r['title']),
          subtitle: Text(DateFormat('dd MMM yyyy').format(DateTime.parse(r['date']))),
          onTap: ()=> showDialog(context: context, builder: (_) => Dialog(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(r['imageUrl'])),
              Padding(padding: const EdgeInsets.all(12), child: Text(r['notes'])),
            ]),
          )),
        ));
      },
    );
  }
}
