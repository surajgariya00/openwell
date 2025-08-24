
import 'package:hive_flutter/hive_flutter.dart';
import 'base_repository.dart';

class DoctorsRepo extends BaseRepository<Map> {
  DoctorsRepo(Box box): super(box, 'list');
}
class AppointmentsRepo extends BaseRepository<Map> {
  AppointmentsRepo(Box box): super(box, 'list');
}
class MedsRepo extends BaseRepository<Map> {
  MedsRepo(Box box): super(box, 'list');
}
class JournalRepo extends BaseRepository<Map> {
  JournalRepo(Box box): super(box, 'list');
}
class MoodsRepo extends BaseRepository<Map> {
  MoodsRepo(Box box): super(box, 'list');
}
class RecordsRepo extends BaseRepository<Map> {
  RecordsRepo(Box box): super(box, 'list');
}
class AuditRepo extends BaseRepository<Map> {
  AuditRepo(Box box): super(box, 'list');
}
