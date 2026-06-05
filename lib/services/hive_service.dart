import 'package:hive_flutter/hive_flutter.dart';

import '../models/user_model.dart';
import '../models/mood_model.dart';
import '../models/journal_model.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserModelAdapter());
    }

    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(MoodModelAdapter());
    }

    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(JournalModelAdapter());
    }

    await Hive.openBox<UserModel>('users');
    await Hive.openBox<MoodModel>('moods');
    await Hive.openBox<JournalModel>('journal');
    await Hive.openBox('gameData');
    await Hive.openBox('session');
  }
}