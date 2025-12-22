import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../game_provider.dart';
import '../../memory_card.dart';


class CardWidget extends StatelessWidget {
  final MemoryCard card;
  final VoidCallback onTap;
  final int index;

  const CardWidget({
    Key? key,
    required this.card,
    required this.onTap,
    required this.index,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: card.isMatched ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: card.isMatched
              ? Colors.green.shade200
              : Colors.blue.shade400,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: _buildCardContent(context),
        ),
      ),
    );
  }

  Widget _buildCardContent(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);

    if (card.isFlipped || card.isMatched) {
      // Extract animal name from path (e.g., 'assets/images/cat.png' -> 'cat')
      String animalName = card.imageAsset
          .split('/')
          .last
          .replaceAll('.png', '');

      // Format the name based on settings
      String displayName = animalName;
      if (gameProvider.settings.useUppercase) {
        displayName = displayName.toUpperCase();
      } else {
        // Capitalize first letter only (proper case)
        displayName = displayName[0].toUpperCase() +
            displayName.substring(1).toLowerCase();
      }

      // Show the image with optional animal name
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animal image
            Expanded(
              flex: gameProvider.settings.showAnimalNames ? 3 : 4,
              child: Image.asset(
                card.imageAsset,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback if image not found
                  return Icon(
                    Icons.pets,
                    size: 40,
                    color: Colors.white,
                  );
                },
              ),
            ),
            // Animal name (if enabled)
            if (gameProvider.settings.showAnimalNames) ...[
              const SizedBox(height: 4),
              Expanded(
                flex: 1,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    displayName,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: card.isMatched
                          ? Colors.green.shade800
                          : Colors.white,
                      shadows: const [
                        Shadow(
                          color: Colors.black45,
                          offset: Offset(1, 1),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ],
        ),
      );
    } else {
      // Show card back with question mark
      return const Icon(
        Icons.help_outline,
        size: 40,
        color: Colors.white,
      );
    }
  }
}