import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/theme.dart';

import 'services/hive_service.dart';

import 'providers/auth_provider.dart';
import 'providers/mood_provider.dart';
import 'providers/journal_provider.dart';

import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();
  await initializeDateFormatting('es');
  Intl.defaultLocale = 'es';

  runApp(const AutoAyudateApp());
}

class AutoAyudateApp extends StatelessWidget {
  const AutoAyudateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(),
        ),

        ChangeNotifierProvider<MoodProvider>(
          create: (_) => MoodProvider(),
        ),

        ChangeNotifierProvider<JournalProvider>(
          create: (_) => JournalProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Auto-Ayúdate',
        debugShowCheckedModeBanner: false,

        theme: AppTheme.lightTheme,

        home: const SplashScreen(),
      ),
    );
  }
}