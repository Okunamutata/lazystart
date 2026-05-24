import 'package:objectbox/objectbox.dart';

@Entity()
class SettingsEntry {
  @Id()
  int id = 0;

  @Unique(onConflict: ConflictStrategy.replace)
  late String key;

  String? jsonValue;

  SettingsEntry({this.id = 0, required this.key, this.jsonValue});
}
