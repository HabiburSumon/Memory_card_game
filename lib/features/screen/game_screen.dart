import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../game_provider.dart';
import '../widget/card_widget.dart';


class GameScreen extends StatelessWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text(
          'Memory Card Game',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.purple.shade300,
        elevation: 0,
        actions: [
          Consumer<GameProvider>(
            builder: (context, gameProvider, child) {
              return IconButton(
                icon: Icon(
                  gameProvider.isSoundEnabled
                      ? Icons.volume_up
                      : Icons.volume_off,
                ),
                onPressed: () => gameProvider.toggleSound(),
                tooltip: gameProvider.isSoundEnabled
                    ? 'Mute sounds'
                    : 'Enable sounds',
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _showDifficultyDialog(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<GameProvider>(
          builder: (context, gameProvider, child) {
            return Column(
              children: [
                // Score panel
                _buildScorePanel(gameProvider),

                // Game grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: _buildGameGrid(gameProvider),
                  ),
                ),

                // Reset button
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton.icon(
                    onPressed: () => gameProvider.resetGame(),
                    icon: const Icon(Icons.refresh),
                    label: const Text(
                      'New Game',
                      style: TextStyle(fontSize: 18),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple.shade400,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildScorePanel(GameProvider gameProvider) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildScoreItem(
            'Moves',
            gameProvider.moves.toString(),
            Icons.touch_app,
            Colors.blue,
          ),
          _buildScoreItem(
            'Pairs',
            '${gameProvider.matchedPairs}/${gameProvider.totalPairs}',
            Icons.check_circle,
            Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildScoreItem(
      String label,
      String value,
      IconData icon,
      Color color,
      ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildGameGrid(GameProvider gameProvider) {
    if (gameProvider.isGameComplete) {
      return _buildWinScreen(gameProvider);
    }

    // Add safety check
    if (gameProvider.cards.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: gameProvider.gridSize,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: gameProvider.cards.length,
      itemBuilder: (context, index) {
        return CardWidget(
          card: gameProvider.cards[index],
          index: index,
          onTap: () => gameProvider.flipCard(index),
        );
      },
    );
  }

  Widget _buildWinScreen(GameProvider gameProvider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.emoji_events,
            size: 100,
            color: Colors.amber,
          ),
          const SizedBox(height: 24),
          const Text(
            '🎉 Congratulations! 🎉',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'You completed the game in ${gameProvider.moves} moves!',
            style: TextStyle(
              fontSize: 20,
              color: Colors.grey.shade700,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showDifficultyDialog(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Game Settings'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Difficulty section
                const Text(
                  'Difficulty Level',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                _buildDifficultyOption(context, 'Easy', 2, '2x2 (2 pairs)'),
                _buildDifficultyOption(context, 'Medium', 4, '4x4 (8 pairs)'),
                _buildDifficultyOption(context, 'Hard', 6, '6x6 (18 pairs)'),

                const Divider(height: 24),

                // Display options
                const Text(
                  'Display Options',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                Consumer<GameProvider>(
                  builder: (context, provider, child) {
                    return Column(
                      children: [
                        SwitchListTile(
                          title: const Text('Show Animal Names'),
                          subtitle: const Text('Help children learn spelling'),
                          value: provider.settings.showAnimalNames,
                          onChanged: (value) {
                            provider.toggleShowNames();
                          },
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        if (provider.settings.showAnimalNames)
                          SwitchListTile(
                            title: const Text('Uppercase Text'),
                            subtitle: Text(
                              provider.settings.useUppercase
                                  ? 'Example: CAT'
                                  : 'Example: Cat',
                            ),
                            value: provider.settings.useUppercase,
                            onChanged: (value) {
                              provider.toggleUppercase();
                            },
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDifficultyOption(
      BuildContext context,
      String label,
      int gridSize,
      String description,
      ) {
    final currentGridSize = Provider.of<GameProvider>(context).gridSize;
    final isSelected = currentGridSize == gridSize;

    return RadioListTile<int>(
      title: Text(label),
      subtitle: Text(description),
      value: gridSize,
      groupValue: currentGridSize,
      onChanged: (int? value) {
        if (value != null) {
          Provider.of<GameProvider>(context, listen: false)
              .setDifficulty(value);
        }
      },
      dense: true,
      contentPadding: EdgeInsets.zero,
    );
  }
}