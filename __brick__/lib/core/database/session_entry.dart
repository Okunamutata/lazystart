import 'package:objectbox/objectbox.dart';

@Entity()
class SessionEntry {
  @Id()
  int id = 0;

  @Unique(onConflict: ConflictStrategy.replace)
  late String key;

  String? jsonValue;

  SessionEntry({this.id = 0, required this.key, this.jsonValue});
}
