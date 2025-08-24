
import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox('user'),
      Hive.openBox('doctors'),
      Hive.openBox('appointments'),
      Hive.openBox('meds'),
      Hive.openBox('journal'),
      Hive.openBox('moods'),
      Hive.openBox('records'),
      Hive.openBox('audit'),
    ]);
  }

  static Box box(String name) => Hive.box(name);
}
