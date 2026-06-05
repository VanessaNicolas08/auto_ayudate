import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/mood_model.dart';

class MoodProvider extends ChangeNotifier {
  final List<MoodModel> _moods = [];
  late final Box _sessionBox;

  MoodProvider() {
    _sessionBox = Hive.box('session');
    _sessionBox.listenable(keys: ['email']).addListener(_loadMoods);
    _loadMoods();
  }

  List<MoodModel> get moods => List.unmodifiable(_moods);

  String? get latestMood => _moods.isNotEmpty ? _moods.first.mood : null;

  Map<String, int> get summary {
    const moodKeys = [
      '😊 Muy bien',
      '🙂 Bien',
      '😐 Más o menos',
      '😞 Mal',
      '😭 Muy mal',
      '🤷 No sé',
    ];

    final counts = <String, int>{};
    for (final mood in moodKeys) {
      counts[mood] = 0;
    }

    for (final entry in _moods) {
      counts[entry.mood] = (counts[entry.mood] ?? 0) + 1;
    }

    return counts;
  }

  String _sanitizeEmail(String email) {
    return email.replaceAll(RegExp(r'[^A-Za-z0-9_]'), '_');
  }

  Future<String> _userBoxName() async {
    final email = _sessionBox.get('email') as String?;
    if (email == null || email.isEmpty) {
      return 'moods_guest';
    }
    return 'moods_${_sanitizeEmail(email)}';
  }

  Future<Box<MoodModel>> _openUserBox() async {
    final boxName = await _userBoxName();
    if (!Hive.isBoxOpen(boxName)) {
      return await Hive.openBox<MoodModel>(boxName);
    }
    return Hive.box<MoodModel>(boxName);
  }

  Future<void> _loadMoods() async {
    final box = await _openUserBox();
    _moods
      ..clear()
      ..addAll(box.values.toList().reversed);
    notifyListeners();
  }

  Future<void> addMood(String mood) async {
    final box = await _openUserBox();

    await box.add(
      MoodModel(
        mood: mood,
        date: DateTime.now(),
      ),
    );

    await _loadMoods();
  }

  Future<void> removeMood(int index) async {
    final entry = _moods[index];
    await entry.delete();
    await _loadMoods();
  }

  @override
  void dispose() {
    _sessionBox.listenable(keys: ['email']).removeListener(_loadMoods);
    super.dispose();
  }
}