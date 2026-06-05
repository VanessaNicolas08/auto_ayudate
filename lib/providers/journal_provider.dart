import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/journal_model.dart';

class JournalProvider extends ChangeNotifier {
  final List<JournalModel> _entries = [];
  late final Box _sessionBox;

  JournalProvider() {
    _sessionBox = Hive.box('session');
    _sessionBox.listenable(keys: ['email']).addListener(_loadEntries);
    _loadEntries();
  }

  List<JournalModel> get entries => List.unmodifiable(_entries);

  Future<String> _userBoxName() async {
    final email = _sessionBox.get('email') as String?;
    if (email == null || email.isEmpty) {
      return 'journal_guest';
    }
    return 'journal_${_sanitizeEmail(email)}';
  }

  String _sanitizeEmail(String email) {
    return email.replaceAll(RegExp(r'[^A-Za-z0-9_]'), '_');
  }

  Future<Box<JournalModel>> _openUserBox() async {
    final boxName = await _userBoxName();
    if (!Hive.isBoxOpen(boxName)) {
      return await Hive.openBox<JournalModel>(boxName);
    }
    return Hive.box<JournalModel>(boxName);
  }

  Future<void> _loadEntries() async {
    final box = await _openUserBox();
    _entries
      ..clear()
      ..addAll(box.values.toList().reversed);
    notifyListeners();
  }

  Future<void> addEntry(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final box = await _openUserBox();
    await box.add(
      JournalModel(
        text: trimmed,
        date: DateTime.now(),
      ),
    );

    await _loadEntries();
  }

  Future<void> deleteEntry(int index) async {
    final entry = _entries[index];
    await entry.delete();
    await _loadEntries();
  }

  @override
  void dispose() {
    _sessionBox.listenable(keys: ['email']).removeListener(_loadEntries);
    super.dispose();
  }
}