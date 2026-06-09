import 'package:flutter/material.dart';

void main() {
  runApp(const ScoreKeeperApp());
}

class ScoreKeeperApp extends StatelessWidget {
  const ScoreKeeperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScoreKeeper',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E88E5),
          brightness: Brightness.dark,
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const ScoreboardPage(),
    );
  }
}

class ScoreboardPage extends StatefulWidget {
  const ScoreboardPage({super.key});

  @override
  State<ScoreboardPage> createState() => _ScoreboardPageState();
}

class _ScoreboardPageState extends State<ScoreboardPage> {
  int _leftScore = 0;
  int _rightScore = 0;

  void _changeLeftScore(int delta) {
    setState(() {
      _leftScore = (_leftScore + delta).clamp(0, 999);
    });
  }

  void _changeRightScore(int delta) {
    setState(() {
      _rightScore = (_rightScore + delta).clamp(0, 999);
    });
  }

  void _resetScores() {
    setState(() {
      _leftScore = 0;
      _rightScore = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080A0F),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            final isLandscape = orientation == Orientation.landscape;

            return Stack(
              children: [
                Flex(
                  direction: isLandscape ? Axis.horizontal : Axis.vertical,
                  children: [
                    Expanded(
                      child: ScorePanel(
                        label: 'PLAYER A',
                        score: _leftScore,
                        color: const Color(0xFF1976D2),
                        onAdd: () => _changeLeftScore(1),
                        onSubtract: () => _changeLeftScore(-1),
                      ),
                    ),
                    Expanded(
                      child: ScorePanel(
                        label: 'PLAYER B',
                        score: _rightScore,
                        color: const Color(0xFFC62828),
                        onAdd: () => _changeRightScore(1),
                        onSubtract: () => _changeRightScore(-1),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: FilledButton.tonalIcon(
                    onPressed: _resetScores,
                    icon: const Icon(Icons.refresh),
                    label: const Text('RESET'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ScorePanel extends StatelessWidget {
  const ScorePanel({
    super.key,
    required this.label,
    required this.score,
    required this.color,
    required this.onAdd,
    required this.onSubtract,
  });

  final String label;
  final int score;
  final Color color;
  final VoidCallback onAdd;
  final VoidCallback onSubtract;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.92),
            color.withValues(alpha: 0.34),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.4,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: FittedBox(
                fit: BoxFit.contain,
                child: Text(
                  '$score',
                  style: const TextStyle(
                    fontSize: 220,
                    fontWeight: FontWeight.w900,
                    height: 0.9,
                    letterSpacing: -10,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScoreButton(
                  label: '-1',
                  icon: Icons.remove,
                  onPressed: onSubtract,
                ),
                const SizedBox(width: 16),
                ScoreButton(label: '+1', icon: Icons.add, onPressed: onAdd),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ScoreButton extends StatelessWidget {
  const ScoreButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 28),
      label: Text(label),
      style: FilledButton.styleFrom(
        minimumSize: const Size(112, 56),
        textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
      ),
    );
  }
}
