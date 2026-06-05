import 'package:hive/hive.dart';

part 'mood_model.g.dart';

@HiveType(typeId: 1)
class MoodModel extends HiveObject {
  @HiveField(0)
  String mood;

  @HiveField(1)
  DateTime date;

  MoodModel({
    required this.mood,
    required this.date,
  });
}