import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';

class GamesScreen extends StatefulWidget {
  const GamesScreen({super.key});

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  int _selectedGameIndex = -1;
  int _remainingSeconds = 0;
  Timer? _timer;
  final _gratitudeController = TextEditingController();
  final List<String> _gratitudeNotes = [];
  String _mindfulPrompt = 'Cuenta 5 cosas que te hagan sonreír hoy.';
  String _currentAffirmation = 'Soy capaz de enfrentar lo que venga.';
  final _emotionController = TextEditingController();
  final List<String> _emotionNotes = [];
  Box<dynamic>? _gameBox;

  final games = [
    {
      'title': 'Respira con calma',
      'subtitle': 'Sigue un pequeño ejercicio de respiración',
      'icon': '🌬️',
    },
    {
      'title': 'Gratitud rápida',
      'subtitle': 'Escribe algo que agradeces hoy',
      'icon': '🌼',
    },
    {
      'title': 'Momento consciente',
      'subtitle': 'Observa y describe algo amable del ahora',
      'icon': '👁️',
    },
    {
      'title': 'Escaneo corporal',
      'subtitle': 'Siente cada parte de tu cuerpo',
      'icon': '🧘',
    },
    {
      'title': 'Visualización guiada',
      'subtitle': 'Imagina tu lugar de paz perfecta',
      'icon': '🌈',
    },
    {
      'title': 'Expresar emociones',
      'subtitle': 'Dibuja o escribe tu emoción actual',
      'icon': '🎨',
    },
    {
      'title': 'Afirmaciones',
      'subtitle': 'Repite frases positivas contigo mismo',
      'icon': '✨',
    },
  ];

  String? _currentUserEmail;

  @override
  void dispose() {
    _timer?.cancel();
    _gratitudeController.dispose();
    _emotionController.dispose();
    super.dispose();
  }

  Future<void> _loadSavedGameData() async {
    // read current user synchronously to avoid using context after await
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final key = auth.currentUser?.email ?? 'guest';

    _gameBox = await Hive.openBox('gameData');
    final stored = _gameBox?.get(key) as Map<dynamic, dynamic>?;

    if (mounted) {
      setState(() {
        _gratitudeNotes.clear();
        _emotionNotes.clear();
        _mindfulPrompt = 'Cuenta 5 cosas que te hagan sonreír hoy.';
        _currentAffirmation = 'Soy capaz de enfrentar lo que venga.';

        if (stored != null) {
          _gratitudeNotes.addAll(List<String>.from(stored['gratitude'] ?? []));
          _emotionNotes.addAll(List<String>.from(stored['emotions'] ?? []));
          _mindfulPrompt = stored['mindfulPrompt'] as String? ?? _mindfulPrompt;
          _currentAffirmation = stored['affirmation'] as String? ?? _currentAffirmation;
        }
      });
    }

  }

  Future<void> _saveUserGameData() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final user = auth.currentUser;
    if (user == null) return;

    _gameBox ??= await Hive.openBox('gameData');

    await _gameBox?.put(user.email, {
      'gratitude': _gratitudeNotes,
      'emotions': _emotionNotes,
      'mindfulPrompt': _mindfulPrompt,
      'affirmation': _currentAffirmation,
    });
  }

  void _selectGame(int index) {
    _timer?.cancel();
    setState(() {
      _selectedGameIndex = index;
      _remainingSeconds = 0;
    });
  }

  void _startBreathing() {
    _timer?.cancel();
    setState(() {
      _remainingSeconds = 16;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds == 0) {
        timer.cancel();
      } else {
        setState(() {
          _remainingSeconds -= 1;
        });
      }
    });
  }

  void _addGratitude() {
    final text = _gratitudeController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _gratitudeNotes.add(text);
      _gratitudeController.clear();
    });
    _saveUserGameData();
  }

  void _refreshMindfulPrompt() {
    final prompts = [
      'Encuentra un color bonito y descríbelo en tu mente.',
      'Escucha un sonido cercano y sigue su ritmo con tu respiración.',
      'Siente el contacto de tu ropa y agradece tu cuerpo.',
      'Observa la luz o sombra y nómbrala en tu interior.',
      'Nómbralo: busca 5 cosas que puedas ver, 4 que puedas tocar, 3 que puedas oír, 2 que puedas oler, 1 que puedas probar.',
      'Cierra los ojos y siente tu respiración natural sin intentar cambiarla.',
      'Observa una parte de tu cuerpo con curiosidad amable, sin juzgar.',
      'Visualiza un lugar que te haga sentir en paz y permanece allí 3 minutos.',
      'Toca tres texturas diferentes alrededor tuyo y describe cómo se sienten.',
      'Respira y cuenta: inhala 1, 2, 3... exhala 1, 2, 3... repite 5 veces.',
      'Observa una planta, flor o árbol y aprecia cada detalle.',
      'Canta una canción en tu mente, nota cada palabra y emoción.',
      'Masajea tus manos lentamente y siente cada parte.',
      'Mira el cielo o una ventana sin pensar, solo observa.',
      'Huele algo que te guste (flores, velas, café) y disfruta el aroma.',
      'Siente tus pies en el suelo y conecta con la tierra.',
      'Observa un objeto simple (vaso, taza) como si lo vieras por primera vez.',
      'Estira lentamente cada parte de tu cuerpo con atención plena.',
      'Escucha tu respiración: es el latido de la vida en ti.',
      'Nómbralo: tres cosas que te causen estrés, tres que te calmen.',
      'Observa una gota de agua, una hoja, una piedra con admiración.',
      'Camina lentamente en un lugar y siente cada paso.',
      'Haz una pausa y pregúntate: ¿qué necesito en este momento?',
      'Respira en 4 tiempos: inhala 4, mantén 4, exhala 4, pausa 4.',
      'Visualiza tu emoción como un color y déjalo flotar en el cielo.',
      'Toca tu pecho y siente los latidos de tu corazón.',
      'Observa las nubes (o el techo) sin nombres, solo formas.',
      'Habla con gentileza contigo mismo: ¿qué te dirías a un amigo?',
      'Nota 5 cosas que agradeces en este momento, sin importar qué tan pequeñas.',
      'Cierra los ojos y escucha todos los sonidos sin juzgarlos.',
      'Siente la gravedad que te sostiene al suelo, seguro y estable.',
      'Abre los ojos lentamente y aprecia todo lo que ves.',
      'Recuerda un momento de paz y permite que vuelva a ti.',
      'Observa cómo cambia tu cuerpo cuando respiras profundo.',
      'Dile a tu cuerpo gracias por todo lo que hace por ti.',
      'Visualiza un color calmante y rodéate de él.',
      'Crea una frase amable: repítela 3 veces con intención.',
      'Nota dónde guardas tensión y envíale respiración consciente.',
      'Observa el presente: está sucediendo aquí y ahora.',
      'Canta mentalmente o en voz baja una melodía que te traiga paz.',
      'Siente el aire en tu piel: es el contacto del mundo contigo.',
      'Agradece tu mente por intentar protegerte, aunque a veces es excesiva.',
      'Observa un insecto, pájaro o animal con curiosidad y respeto.',
      'Respira como si llevaras aire a cada parte de tu cuerpo que lo necesita.',
      'Nómbralo: un pensamiento positivo que tuviste hoy.',
      'Visualiza que el estrés sale de ti con cada exhalación.',
      'Toca lentamente tu cara y agradece cada parte.',
      'Mira algo que hayas visto mil veces como si fuera nuevo.',
      'Permite que la naturaleza (sonidos, luz) te llene de calma.',
      'Pregúntate: ¿qué me hace sentir vivo en este momento?',
      'Nota la temperatura del aire alrededor tuyo.',
      'Visualiza tu día perfecto en detalles pequeños y hermosos.',
    ];
    setState(() {
      _mindfulPrompt = (prompts..shuffle()).first;
    });
    _saveUserGameData();
  }

  void _refreshAffirmation() {
    final affirmations = [
      'Soy capaz de enfrentar lo que venga.',
      'Mi valor no depende de mis logros.',
      'Merezco amor y compasión, especialmente mía.',
      'Cada día es una nueva oportunidad.',
      'Soy más fuerte de lo que creo.',
      'Mis errores me hacen crecer.',
      'Tengo derecho a estar aquí.',
      'Puedo manejar la incertidumbre.',
      'Merezco descansar sin culpa.',
      'Mi presencia importa.',
    ];
    setState(() {
      _currentAffirmation = (affirmations..shuffle()).first;
    });
    _saveUserGameData();
  }

  void _addEmotionNote() {
    final text = _emotionController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _emotionNotes.add(text);
      _emotionController.clear();
    });
    _saveUserGameData();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final currentEmail = auth.currentUser?.email;
    if (currentEmail != _currentUserEmail) {
      _currentUserEmail = currentEmail;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _loadSavedGameData();
        }
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Juegos y ejercicios'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Juegos para distraerte y sentirte mejor',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Selecciona un juego para relajarte, ejercitar tu atención y dejar ir el estrés.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          ...games.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.purple.shade100,
                  child: Text(item['icon']!),
                ),
                title: Text(item['title']!),
                subtitle: Text(item['subtitle']!),
                trailing: ElevatedButton(
                  onPressed: () => _selectGame(index),
                  child: const Text('Abrir'),
                ),
              ),
            );
          }),
          if (_selectedGameIndex >= 0) ...[
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: _buildSelectedGame(context),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSelectedGame(BuildContext context) {
    switch (_selectedGameIndex) {
      case 0:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Respira con calma',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Inhala contando hasta 4, mantén 4 segundos, exhala 4 segundos. Repite mientras te concentras en tu cuerpo.',
            ),
            const SizedBox(height: 20),
            if (_remainingSeconds > 0)
              Center(
                child: Text(
                  'Tiempo restante: $_remainingSeconds s',
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              )
            else
              const Text(
                'Pulsa iniciar para comenzar el ejercicio.',
                style: TextStyle(fontSize: 16),
              ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: _startBreathing,
                child: const Text('Iniciar ejercicio'),
              ),
            ),
          ],
        );
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Lista de gratitud',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text('Escribe algo que agradeces hoy y ponlo en tu lista.'),
            const SizedBox(height: 16),
            TextField(
              controller: _gratitudeController,
              decoration: const InputDecoration(
                hintText: 'Escribe algo bueno de hoy',
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _addGratitude,
              child: const Text('Agregar a mi lista'),
            ),
            if (_gratitudeNotes.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text(
                'Tu lista de gratitud',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ..._gratitudeNotes.map(
                (note) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green),
                      const SizedBox(width: 12),
                      Expanded(child: Text(note)),
                    ],
                  ),
                ),
              ),
            ],
          ],
        );
      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Momento consciente',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              _mindfulPrompt,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _refreshMindfulPrompt,
              child: const Text('Cambiar sugerencia'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Tómate un momento para leer la sugerencia y observar cómo te sientes con ella.',
            ),
          ],
        );
      case 3:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Escaneo corporal',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Recorre cada parte de tu cuerpo con atención amorosa. Comienza desde los pies y sube lentamente hasta la cabeza.',
            ),
            const SizedBox(height: 20),
            const Text('Instrucciones:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('1. Siéntate cómodo\n2. Cierra los ojos\n3. Siente tus pies\n4. Sube lentamente\n5. Respira profundo'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('✨ Escaneo completado. ¡Bien hecho!')),
                );
              },
              child: const Text('He terminado'),
            ),
          ],
        );
      case 4:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Visualización guiada',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Imagina tu lugar de paz perfecto. Un sitio donde te sientes seguro y relajado.',
            ),
            const SizedBox(height: 20),
            const Text('Piensa en:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('• Los colores que ves\n• Los sonidos que escuchas\n• Las texturas que tocas\n• Los aromas presentes'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('🌈 Vuelve siempre que lo necesites')),
                );
              },
              child: const Text('Regreso'),
            ),
          ],
        );
      case 5:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Expresar tus emociones',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text('Escribe o describe cómo te sientes ahora mismo.'),
            const SizedBox(height: 16),
            TextField(
              controller: _emotionController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Mi emoción es...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _addEmotionNote,
              child: const Text('Guardar'),
            ),
            if (_emotionNotes.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text('Emociones guardadas:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              ..._emotionNotes.map((note) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Icon(Icons.favorite, color: Colors.purple, size: 16),
                    const SizedBox(width: 8),
                    Expanded(child: Text(note, style: const TextStyle(fontSize: 14))),
                  ],
                ),
              )),
            ],
          ],
        );
      case 6:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Afirmaciones positivas',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text('Repite esta frase varias veces con intención y creencia.'),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.purple.shade200),
              ),
              child: Text(
                _currentAffirmation,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.purple),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _refreshAffirmation,
              icon: const Icon(Icons.refresh),
              label: const Text('Nueva afirmación'),
            ),
            const SizedBox(height: 16),
            const Text(
              '💫 Puedes repetir la afirmación en voz alta o mentalmente, las veces que necesites hoy.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
