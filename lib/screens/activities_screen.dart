import 'package:flutter/material.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final activities = [
      {
        'title': 'Respira con calma',
        'subtitle': 'Haz respiraciones profundas por 2 minutos',
        'icon': '🌿',
      },
      {
        'title': 'Dibuja tu día',
        'subtitle': 'Traza algo que represente cómo te sientes',
        'icon': '🎨',
      },
      {
        'title': 'Lista de gratitud',
        'subtitle': 'Escribe 3 cosas buenas de hoy',
        'icon': '📝',
      },
      {
        'title': 'Pausa consciente',
        'subtitle': 'Tómate un momento y observa tu entorno',
        'icon': '☕',
      },
      {
        'title': 'Música suave',
        'subtitle': 'Escucha una canción relajante',
        'icon': '🎵',
      },
      {
        'title': 'Camina un poco',
        'subtitle': 'Sal a caminar 5 minutos y respira',
        'icon': '🚶',
      },
      {
        'title': 'Hidratación',
        'subtitle': 'Toma agua y deja que tu cuerpo se relaje',
        'icon': '💧',
      },
      {
        'title': 'Observa el presente',
        'subtitle': 'Mira por la ventana y siente el momento',
        'icon': '🌞',
      },
      {
        'title': 'Juego creativo',
        'subtitle': 'Escribe palabras bonitas sobre ti',
        'icon': '🎲',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Actividades para ti'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: activities.length,
        itemBuilder: (context, index) {
          final activity = activities[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.purple.shade100,
                child: Text(activity['icon']!),
              ),
              title: Text(activity['title']!),
              subtitle: Text(activity['subtitle']!),
            ),
          );
        },
      ),
    );
  }
}
