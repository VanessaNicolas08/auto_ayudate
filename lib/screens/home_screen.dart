import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../providers/auth_provider.dart';
import '../providers/mood_provider.dart';
import 'activities_screen.dart';
import 'dashboard_screen.dart';
import 'games_screen.dart';
import 'journal_screen.dart';
import 'music_screen.dart';
import 'mood_screen.dart';
import 'profile_screen.dart';
import 'psychology_info_screen.dart';
import 'tips_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onBottomNavTap(int index) {
    if (index == _selectedIndex) return;

    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const JournalScreen()),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MoodScreen()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfileScreen()),
        );
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final moodProvider = context.watch<MoodProvider>();
    final todayTip = TipsScreen.tips[DateTime.now().day % TipsScreen.tips.length];
    final lastMood = moodProvider.latestMood ?? 'Aún no has registrado un estado';

    final cards = [
      {
        'title': 'Diario personal',
        'subtitle': 'Escribe cómo te sientes cada día',
        'icon': Icons.book,
        'screen': const JournalScreen(),
      },
      {
        'title': 'Estado de ánimo',
        'subtitle': 'Registra tu humor con emojis',
        'icon': Icons.sentiment_satisfied,
        'screen': const MoodScreen(),
      },
      {
        'title': 'Consejos diarios',
        'subtitle': 'Pequeños mensajes para animarte',
        'icon': Icons.lightbulb,
        'screen': const TipsScreen(),
      },
      {
        'title': 'Actividades',
        'subtitle': 'Ejercicios creativos y relajantes',
        'icon': Icons.self_improvement,
        'screen': const ActivitiesScreen(),
      },
      {
        'title': 'Juegos',
        'subtitle': 'Ejercicios para distraerte y calmarte',
        'icon': Icons.casino,
        'screen': const GamesScreen(),
      },
      {
        'title': 'Música relajante',
        'subtitle': 'Pistas suaves para acompañar tu día',
        'icon': Icons.music_note,
        'screen': const MusicScreen(),
      },
      {
        'title': 'Guía emocional',
        'subtitle': 'Conceptos clave y apoyo práctico',
        'icon': Icons.psychology,
        'screen': const PsychologyInfoScreen(),
      },
      {
        'title': 'Dashboard emocional',
        'subtitle': 'Ve tus estados de ánimo en gráficos',
        'icon': Icons.show_chart,
        'screen': const DashboardScreen(),
      },
      {
        'title': 'Perfil',
        'subtitle': 'Tu cuenta y opciones',
        'icon': Icons.person,
        'screen': const ProfileScreen(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Auto-Ayúdate'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              '¡Hola, ${user?.name ?? 'amigo'}!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Fecha: ${DateFormat.yMMMMd('es').format(DateTime.now())}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Consejo del día',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      todayTip,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Último estado registrado',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      lastMood,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: cards.map(
                (item) {
                  return SizedBox(
                    width: MediaQuery.of(context).size.width / 2 - 30,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(18),
                        backgroundColor: Theme.of(context).cardColor,
                        foregroundColor: Theme.of(context).colorScheme.onSurface,
                        shadowColor: Theme.of(context).cardTheme.shadowColor,
                        elevation: Theme.of(context).cardTheme.elevation ?? 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => item['screen'] as Widget,
                          ),
                        );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            item['icon'] as IconData,
                            size: 32,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            item['title'] as String,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['subtitle'] as String,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ).toList(),
            ),
            const SizedBox(height: 24),
            Text(
              'Tu espacio para sentirte mejor',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Explora las secciones para escribir, registrar tus emociones, recibir apoyo y practicar actividades relajantes.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey.shade600,
        onTap: _onBottomNavTap,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Diario',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sentiment_satisfied),
            label: 'Ánimo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}