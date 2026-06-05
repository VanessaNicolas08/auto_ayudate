import 'package:hive/hive.dart';

part 'journal_model.g.dart';

@HiveType(typeId: 2)
class JournalModel extends HiveObject {
  @HiveField(0)
  String text;

  @HiveField(1)
  DateTime date;

  JournalModel({
    required this.text,
    required this.date,
  });
}