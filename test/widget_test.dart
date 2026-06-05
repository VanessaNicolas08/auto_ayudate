// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:hive/hive.dart';
import 'package:auto_ayudate/models/user_model.dart';
import 'package:auto_ayudate/models/mood_model.dart';
import 'package:auto_ayudate/models/journal_model.dart';

import 'package:auto_ayudate/main.dart';

void main() {
  setUpAll(() async {
    WidgetsFlutterBinding.ensureInitialized();

    final tempDir = Directory.systemTemp.createTempSync();
    Hive.init(tempDir.path);

    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(UserModelAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(MoodModelAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(JournalModelAdapter());

    await Hive.openBox<UserModel>('users');
    await Hive.openBox<MoodModel>('moods');
    await Hive.openBox<JournalModel>('journal');

    await initializeDateFormatting('es');
    Intl.defaultLocale = 'es';
  });

  testWidgets('App builds smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AutoAyudateApp());

    expect(find.byType(AutoAyudateApp), findsOneWidget);
  });
}
