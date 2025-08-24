
import 'package:hive_flutter/hive_flutter.dart';

Future<void> seedDataIfNeeded() async {
  final user = Hive.box('user');
  if (user.get('seeded') == true) return;

  await user.putAll({'name': 'Guest', 'theme': 'system', 'role': 'member'});

  final doctors = Hive.box('doctors');
  await doctors.put('list', [
    {
      'id': 'd1',
      'name': 'Dr. Ayesha Khan',
      'specialty': 'General Physician',
      'imageUrl': 'https://images.unsplash.com/photo-1550831107-1553da8c8464?q=80&w=1200&auto=format&fit=crop',
      'rating': 4.8,
      'languages': ['English','Hindi'],
      'bio': 'Preventive care and holistic wellness.',
      'locations': ['Telemedicine','Mumbai']
    },
    {
      'id': 'd2',
      'name': 'Dr. Lucas Meyer',
      'specialty': 'Psychiatry',
      'imageUrl': 'https://images.unsplash.com/photo-1607746882042-944635dfe10e?q=80&w=1200&auto=format&fit=crop',
      'rating': 4.7,
      'languages': ['English','German'],
      'bio': 'Anxiety, mood, and sleep disorders.',
      'locations': ['Telemedicine','Berlin']
    },
    {
      'id': 'd3',
      'name': 'Dr. Sahana Nair',
      'specialty': 'Pediatrics',
      'imageUrl': 'https://images.unsplash.com/photo-1527613426441-4da17471b66d?q=80&w=1200&auto=format&fit=crop',
      'rating': 4.9,
      'languages': ['English','Malayalam'],
      'bio': 'Family-first approach to child care.',
      'locations': ['Telemedicine','Bengaluru']
    },
  ]);

  final now = DateTime.now();
  await Hive.box('appointments').put('list', [
    {'id': 'a1', 'doctorId': 'd2', 'doctorName': 'Dr. Lucas Meyer', 'time': now.add(const Duration(days: 2)).toIso8601String(), 'mode':'video', 'notes': 'Sleep routine'},
  ]);

  await Hive.box('meds').put('list', [
    {'id': 'm1','name':'Vitamin D3','dosage':'1000 IU','times':['08:00'],'takenDates':[]},
    {'id': 'm2','name':'Atorvastatin','dosage':'10 mg','times':['21:00'],'takenDates':[]},
  ]);

  final journal = List.generate(14, (i){
    final dt = now.subtract(Duration(days: i));
    final score = 2 + (i % 3);
    final mood = ['Low','Neutral','Good','Great'][score-1];
    return {'id': 'j$i','date': dt.toIso8601String(),'mood': mood,'moodScore': score,'text': 'Entry for ${dt.toIso8601String().split("T").first}'};
  });
  await Hive.box('journal').put('list', journal);

  final moods = List.generate(14, (i){
    final dt = now.subtract(Duration(days: i));
    final score = 2 + (i % 3);
    return {'date': dt.toIso8601String(), 'score': score};
  });
  await Hive.box('moods').put('list', moods);

  await Hive.box('records').put('list', [
    {'id': 'r1','title':'Blood Test','date': now.subtract(const Duration(days: 30)).toIso8601String(),'imageUrl':'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1200&auto=format&fit=crop','notes':'All normal'},
    {'id': 'r2','title':'X-Ray Wrist','date': now.subtract(const Duration(days: 120)).toIso8601String(),'imageUrl':'https://images.unsplash.com/photo-1516542076529-1ea3854896e1?q=80&w=1200&auto=format&fit=crop','notes':'Minor sprain'},
  ]);

  await Hive.box('audit').put('list', [
    {'time': now.toIso8601String(), 'action':'seed', 'actor':'system', 'details':'Initial seed'},
  ]);

  await user.put('seeded', true);
}
