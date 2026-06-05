import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  int? _playingIndex;
  PlayerState _playerState = PlayerState.stopped;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  final tracks = [
    {
      'title': 'Brisa tranquila',
      'subtitle': 'Música suave para relajar tu mente',
      'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    },
    {
      'title': 'Atardecer calmado',
      'subtitle': 'Un descanso sonoro para tu día',
      'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    },
    {
      'title': 'Noche serena',
      'subtitle': 'Sonidos delicados para una pausa reconfortante',
      'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
    },
    {
      'title': 'Meditación profunda',
      'subtitle': 'Para conectar con tu interior',
      'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    },
    {
      'title': 'Lluvia suave',
      'subtitle': 'Sonidos naturales para dormir',
      'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    },
    {
      'title': 'Bosque tranquilo',
      'subtitle': 'Caminata relajante entre árboles',
      'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
    },
    {
      'title': 'Olas del mar',
      'subtitle': 'Ritmo oceánico para la calma',
      'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    },
    {
      'title': 'Pájaros al amanecer',
      'subtitle': 'Despertar suave y natural',
      'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    },
  ];

  @override
  void initState() {
    super.initState();
    _audioPlayer.onPlayerStateChanged.listen((state) {
      setState(() {
        _playerState = state;
      });
    });
    _audioPlayer.onDurationChanged.listen((duration) {
      setState(() {
        _duration = duration;
      });
    });
    _audioPlayer.onPositionChanged.listen((position) {
      setState(() {
        _position = position;
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playTrack(int index) async {
    final url = tracks[index]['url']!;
    await _audioPlayer.play(UrlSource(url));
    setState(() {
      _playingIndex = index;
    });
  }

  Future<void> _pauseTrack() async {
    await _audioPlayer.pause();
  }

  Future<void> _stopTrack() async {
    await _audioPlayer.stop();
    setState(() {
      _position = Duration.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isPlaying = _playerState == PlayerState.playing;
    final durationText = _formatDuration(_duration);
    final positionText = _formatDuration(_position);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Música relajante'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Relájate con música suave',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Escoge una pista para escuchar sonidos que te ayuden a calmar la mente.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          ...tracks.asMap().entries.map((entry) {
            final index = entry.key;
            final track = entry.value;
            final isCurrent = _playingIndex == index;
            return Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: ListTile(
                title: Text(track['title']!),
                subtitle: Text(track['subtitle']!),
                trailing: IconButton(
                  icon: Icon(
                    isCurrent && isPlaying ? Icons.pause_circle : Icons.play_circle,
                    size: 36,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: () {
                    if (isCurrent && isPlaying) {
                      _pauseTrack();
                    } else {
                      _playTrack(index);
                    }
                  },
                ),
              ),
            );
          }),
          if (_playingIndex != null) ...[
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reproduciendo: ${tracks[_playingIndex!]['title']}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    Slider(
                      value: _position.inSeconds.toDouble().clamp(0, _duration.inSeconds.toDouble()),
                      min: 0,
                      max: _duration.inSeconds.toDouble().clamp(1, double.infinity),
                      onChanged: (value) async {
                        final position = Duration(seconds: value.toInt());
                        await _audioPlayer.seek(position);
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(positionText),
                        Text(durationText),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: isPlaying ? _pauseTrack : null,
                          child: const Text('Pausar'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _stopTrack,
                          child: const Text('Detener'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
