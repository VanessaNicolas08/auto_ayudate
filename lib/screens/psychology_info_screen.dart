import 'package:flutter/material.dart';

class PsychologyInfoScreen extends StatelessWidget {
  const PsychologyInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final concepts = [
      {
        'title': '¿Qué es la psicología?',
        'content':
            'Es la ciencia que estudia el comportamiento, las emociones y los pensamientos.',
        'icon': Icons.psychology,
        'image':
            'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Autoestima',
        'content': 'Es la valoración positiva que tienes sobre ti mismo.',
        'icon': Icons.favorite,
        'image':
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Amor propio',
        'content': 'Es cuidarte, respetarte y reconocer tu valor.',
        'icon': Icons.self_improvement,
        'image':
            'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Autocuidado',
        'content':
            'Son acciones que haces para cuidar tu bienestar físico y emocional.',
        'icon': Icons.spa,
        'image':
            'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Pedir ayuda',
        'content':
            'Buscar apoyo también es fortaleza. Hablar con alguien puede ayudarte mucho.',
        'icon': Icons.support,
        'image':
            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Mindfulness',
        'content':
            'Prestar atención al presente con amabilidad y sin juzgarte.',
        'icon': Icons.visibility,
        'image':
            'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Resiliencia',
        'content':
            'Es la capacidad de recuperarte y aprender de los momentos difíciles.',
        'icon': Icons.shield,
        'image':
            'https://images.unsplash.com/photo-1521791136064-7986c2920216?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Empatía',
        'content':
            'Capacidad de entender y compartir los sentimientos de otras personas.',
        'icon': Icons.handshake,
        'image':
            'https://images.unsplash.com/photo-1515187029135-18ee286d815b?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Inteligencia emocional',
        'content':
            'Habilidad para reconocer, entender y gestionar tus propias emociones.',
        'icon': Icons.lightbulb,
        'image':
            'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Aceptación',
        'content':
            'Reconocer la realidad tal como es sin intentar cambiarla de inmediato.',
        'icon': Icons.check_circle,
        'image':
            'https://images.unsplash.com/photo-1496307042754-b4aa456c4a2d?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Gratitud',
        'content':
            'Reconocer y valorar lo bueno que hay en tu vida, por pequeño que sea.',
        'icon': Icons.favorite_border,
        'image':
            'https://images.unsplash.com/photo-1494949649107-1e68c57c97c2?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Límites saludables',
        'content':
            'Saber decir que no y proteger tu espacio emocional y físico.',
        'icon': Icons.shield_sharp,
        'image':
            'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=1200&q=80',
      },
      {
        'title': 'Perdón',
        'content':
            'Liberar la carga emocional del resentimiento hacia uno mismo u otros.',
        'icon': Icons.handshake,
        'image':
            'https://images.unsplash.com/photo-1515165562835-c4b7d0632376?auto=format&fit=crop&w=1200&q=80',
      },
    ];

    final organizations = [
      {
        'name': 'Línea de apoyo emocional',
        'info': 'Teléfono gratuito 800-123-4567',
        'icon': Icons.phone,
      },
      {
        'name': 'Organización de ayuda',
        'info': 'Busca grupos de apoyo local y servicios en tu ciudad.',
        'icon': Icons.group,
      },
      {
        'name': 'Consejo para pedir ayuda',
        'info': 'Comparte cómo te sientes con alguien de confianza.',
        'icon': Icons.chat,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Guía emocional')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFECE0F7),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.08),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Aprende más sobre tu bienestar emocional',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF43296B),
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Encontrar palabras, cuidar tus emociones y pedir ayuda es parte de quererte más.',
                  style: TextStyle(fontSize: 16, color: Color(0xFF5E4A7A)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...concepts.asMap().entries.map((entry) {
            final item = entry.value;

            return Card(
              color: const Color(0xFFF6EEFA),
              clipBehavior: Clip.hardEdge,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7A38B2), Color(0xFFD299E5)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white.withOpacity(0.22),
                          child: Icon(
                            item['icon'] as IconData,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item['title'] as String,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: const Color(0xFFF0E6F9),
                    padding: const EdgeInsets.all(18),
                    child: Text(
                      item['content'] as String,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Color(0xFF4A3A6A),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 20),
          const Text(
            'Organizaciones y apoyo',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...organizations.map((item) {
            return Card(
              color: const Color(0xFFEDE0F7),
              child: ListTile(
                leading: Icon(
                  item['icon'] as IconData,
                  color: const Color(0xFF7A38B2),
                ),
                title: Text(
                  item['name'] as String,
                  style: const TextStyle(color: Color(0xFF452C6A)),
                ),
                subtitle: Text(
                  item['info'] as String,
                  style: const TextStyle(color: Color(0xFF6A557D)),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
