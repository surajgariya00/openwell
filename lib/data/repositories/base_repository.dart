
import 'package:hive_flutter/hive_flutter.dart';

abstract class BaseRepository<T> {
  final Box box;
  final String key;
  const BaseRepository(this.box, this.key);

  List<Map> getAll() => (box.get(key, defaultValue: []) as List).cast<Map>();

  Future<void> putAll(List<Map> data) async => box.put(key, data);

  Future<void> add(Map item) async {
    final list = getAll();
    list.add(item);
    await box.put(key, list);
  }

  Future<void> removeWhere(bool Function(Map) predicate) async {
    final list = getAll();
    list.removeWhere(predicate);
    await box.put(key, list);
  }

  Future<void> updateWhere(bool Function(Map) predicate, Map updater(Map)) async {
    final list = getAll();
    for (int i=0;i<list.length;i++) {
      if (predicate(list[i])) list[i] = updater(list[i]);
    }
    await box.put(key, list);
  }
}
