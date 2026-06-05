import 'package:flutter/material.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  static const tips = [
    "✨ Está bien descansar.",
    "💛 No tienes que resolver todo hoy.",
    "🌷 Date crédito por seguir adelante.",
    "🌈 Tus emociones son válidas.",
    "🫶 Hablar contigo con cariño también es autocuidado.",
    "🌿 Un día difícil no significa una vida difícil.",
    "☀️ Pequeños pasos también cuentan.",
    "💜 Eres importante.",
    "🍃 Respira profundo y vuelve al presente.",
    "📖 Expresar lo que sientes te ayuda a aliviar.",
    "🎨 Prueba algo creativo, aunque sea pequeño.",
    "🤝 Pedir ayuda es una señal de fuerza.",
    "🌙 Permítete descansar cuando lo necesites.",
    "🧠 Observa lo que sientes sin juzgarte.",
    "🌸 Tu cuerpo es tu casa, cuídalo con amor.",
    "💎 Tu valor no depende de lo que hagas o produzcas.",
    "🎯 Está bien cambiar de opinión y de planes.",
    "🌊 Las emociones van y vienen como las olas.",
    "🕯️ A veces el descanso es la acción más valiente.",
    "🦋 El crecimiento no siempre es visible al principio.",
    "🌻 Busca lo pequeño y bonito en tu día.",
    "💬 Tu voz merece ser escuchada.",
    "🧘 Meditar puede ser simplemente respirar y estar.",
    "🎪 Aceptar ayuda no te debilita, te fortalece.",
    "🌟 No necesitas ser perfecto para merecer amor.",
    "🍀 Los días grises también son parte de la vida.",
    "🎁 Regalarte tiempo es un acto de amor propio.",
    "🚀 Tu ritmo es válido aunque sea diferente.",
    "🌺 La sanación no es lineal y eso está bien.",
    "💝 Está bien pedir lo que necesitas.",
    "🦅 Puedes ser fuerte y vulnerable al mismo tiempo.",
    "🌙 Las noches oscuras también traen estrellas.",
    "✨ Mereces amabilidad, especialmente la tuya propia.",
    "🎨 Tu vida es una obra maestra en progreso.",
    "🌊 Fluye con la vida en lugar de luchar contra ella.",
    "🧿 Protege tu paz como tu tesoro más valioso.",
    "🌲 Arraiga tus raíces aunque crezcas hacia el cielo.",
    "💫 Tu historia de superación inspira a otros.",
    "🎵 Encuentra tu ritmo y baila a tu tempo.",
    "🌈 Después de cada lluvia llega el arco iris.",
    "🕊️ La paz comienza contigo mismo.",
    "🌼 Cultiva pensamientos que te hagan crecer.",
    "📍 Estás exactamente donde necesitas estar.",
    "🦚 Tu belleza interior brilla más que cualquier máscara.",
    "🌙 Los errores son lecciones, no fracasos.",
    "💚 Quererte a ti mismo no es egoísmo.",
    "🎯 Cada pequeño logro te acerca a tu meta.",
    "🌺 La paciencia es también un tipo de fortaleza.",
    "🔥 Tu pasión por vivir es tu mayor activo.",
    "🌿 Enraízate en el presente, no en lo que pasó.",
    "⭐ Ilumina el camino de otros con tu luz.",
    "🎪 La vida es un viaje, no un destino.",
    "💖 Ama tu cuerpo, es tu primer hogar.",
    "🌸 Florecer significa crecer a tu propio ritmo.",
    "🕯️ Una vela pequeña también ilumina la oscuridad.",
    "🦋 La transformación toma tiempo pero vale la pena.",
    "🌟 Eres suficiente tal como eres ahora mismo.",
    "💫 Tu presencia en este mundo importa.",
  ];

  @override
  Widget build(BuildContext context) {
    final todayIndex = DateTime.now().difference(DateTime(2024, 1, 1)).inDays % tips.length;
    final todayTip = tips[todayIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Consejos diarios'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.purple.shade50,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Consejo de hoy',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    todayTip,
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Todos los consejos',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...tips.map(
            (tip) => Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  tip,
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
