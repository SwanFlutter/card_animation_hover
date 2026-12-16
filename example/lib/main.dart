import 'package:card_animation_hover/card_animation_hover.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Card Animation Hover Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Card Animation Hover'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(40.0),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 24.0,
            runSpacing: 32.0,
            children: [
              _DemoCard(
                label: 'DEFAULT',
                builder: (card, onTap) => CardAnimationHover(
                  card: card,
                  onTap: onTap,
                ),
                card: cards[0],
              ),
              _DemoCard(
                label: 'SCALE',
                builder: (card, onTap) => CardAnimationHover.scale(
                  card: card,
                  onTap: onTap,
                ),
                card: cards[1],
              ),
              _DemoCard(
                label: 'GLOW',
                builder: (card, onTap) => CardAnimationHover.glow(
                  card: card,
                  onTap: onTap,
                  glowColor: Colors.cyanAccent,
                ),
                card: cards[2],
              ),
              _DemoCard(
                label: 'SHOP',
                builder: (card, onTap) => CardAnimationHover.shop(
                  card: card,
                  onTap: onTap,
                  glowColor: Colors.amberAccent,
                ),
                card: cards[3],
              ),
              _DemoCard(
                label: 'SHINE',
                builder: (card, onTap) => CardAnimationHover.shine(
                  card: card,
                  onTap: onTap,
                ),
                card: cards[4],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DemoCard extends StatelessWidget {
  const _DemoCard({
    required this.label,
    required this.builder,
    required this.card,
  });

  final String label;
  final Widget Function(
    Map<String, String> card,
    void Function() onTap,
  ) builder;
  final Map<String, String> card;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6.0),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(999.0),
            border: Border.all(
              color:
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.0,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 16.0),
        builder(
          card,
          () {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text('${card['header']} • $label')),
              );
          },
        ),
      ],
    );
  }
}

final List<Map<String, String>> cards = [
  {
    'image': 'assets/apple_watch_series_7_1.png',
    'header': 'Apple Watch',
    'content': 'Advanced features.',
  },
  {
    'image': 'assets/galaxy_watch_4_3.png',
    'header': 'Galaxy Watch',
    'content': 'Wear OS smartwatch.',
  },
  {
    'image': 'assets/samsung_q_60_a_1.png',
    'header': 'Samsung Q60A',
    'content': 'QLED display.',
  },
  {
    'image': 'assets/apple_watch_series_7_1.png',
    'header': 'Apple Watch',
    'content': 'Shop ready.',
  },
  {
    'image': 'assets/galaxy_watch_4_3.png',
    'header': 'Galaxy Watch',
    'content': 'Glossy sweep.',
  },
];
