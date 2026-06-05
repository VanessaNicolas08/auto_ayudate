import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../providers/mood_provider.dart';
import 'dashboard_screen.dart';

class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MoodProvider>(context);

    final moods = [
      {'emoji': '😊', 'label': 'Muy bien'},
      {'emoji': '🙂', 'label': 'Bien'},
      {'emoji': '😐', 'label': 'Más o menos'},
      {'emoji': '😞', 'label': 'Mal'},
      {'emoji': '😭', 'label': 'Muy mal'},
      {'emoji': '🤷', 'label': 'No sé'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi estado de ánimo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Elige cómo te sientes hoy',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: moods.map((mood) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    shadowColor: Colors.purple.shade50,
                    elevation: 4,
                  ),
                  onPressed: () {
                    final value = '${mood['emoji']} ${mood['label']}';
                    provider.addMood(value);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Guardaste: $value'),
                      ),
                    );
                  },
                  child: Text(
                    '${mood['emoji']} ${mood['label']}',
                    style: const TextStyle(fontSize: 16),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DashboardScreen()),
                );
              },
              icon: const Icon(Icons.show_chart),
              label: const Text('Ver resumen emocional'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Historial reciente',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: provider.moods.isEmpty
                  ? const Center(
                      child: Text(
                        'Aún no has registrado un estado de ánimo.',
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: provider.moods.length,
                      itemBuilder: (context, index) {
                        final mood = provider.moods[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            title: Text(mood.mood),
                            subtitle: Text(
                              DateFormat.yMMMMd('es').add_Hm().format(mood.date),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () {
                                provider.removeMood(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
