import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../game_provider.dart';
import 'game_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade300,
              Colors.purple.shade100,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Game title
                const Icon(
                  Icons.psychology,
                  size: 100,
                  color: Colors.white,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Memory Card Game',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(2, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Match the pairs!',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 60),

                // Difficulty buttons
                _buildDifficultyButton(
                  context,
                  'Easy',
                  '2x2 Grid',
                  2,
                  Colors.green,
                ),
                const SizedBox(height: 16),
                _buildDifficultyButton(
                  context,
                  'Medium',
                  '4x4 Grid',
                  4,
                  Colors.orange,
                ),
                const SizedBox(height: 16),
                _buildDifficultyButton(
                  context,
                  'Hard',
                  '6x6 Grid',
                  6,
                  Colors.red,
                ),
                const SizedBox(height: 8),
                _buildCopyright()
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyButton(
      BuildContext context,
      String title,
      String subtitle,
      int gridSize,
      Color color,
      ) {
    return ElevatedButton(
      onPressed: () {
        final gameProvider = Provider.of<GameProvider>(context, listen: false);
        gameProvider.soundManager.playEffect('click');
        gameProvider.initGame(gridSize: gridSize);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const GameScreen(),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 8,
      ),
      child: SizedBox(
        width: 200,
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildCopyright() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 6),
      child: Text(
        '© ${DateTime.now().year} Habibur Sumon',
        style: TextStyle(
          fontSize: 12,
          color: Colors.black.withOpacity(0.7),
        ),
      ),
    );
  }
}