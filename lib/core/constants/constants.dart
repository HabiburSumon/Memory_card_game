import 'package:flutter/material.dart';

class GameConstants {
  // Colors
  static const Color primaryColor = Color(0xFF9C27B0); // Purple
  static const Color secondaryColor = Color(0xFFE1BEE7); // Light Purple
  static const Color backgroundColor = Color(0xFFF3E5F5); // Very Light Purple
  static const Color cardBackColor = Color(0xFF42A5F5); // Blue
  static const Color matchedCardColor = Color(0xFF66BB6A); // Green
  
  // Durations
  static const Duration flipDuration = Duration(milliseconds: 300);
  static const Duration matchCheckDelay = Duration(milliseconds: 1000);
  static const Duration celebrationDelay = Duration(milliseconds: 500);
  
  // Sizes
  static const double cardBorderRadius = 12.0;
  static const double cardPadding = 8.0;
  static const double gridSpacing = 8.0;
  
  // Game Settings
  static const int easyGridSize = 2;   // 2x2 = 4 cards (2 pairs)
  static const int mediumGridSize = 4; // 4x4 = 16 cards (8 pairs)
  static const int hardGridSize = 6;   // 6x6 = 36 cards (18 pairs)
}

class GameHelper {
  // Calculate score based on moves
  static int calculateScore(int moves, int totalPairs) {
    int perfectMoves = totalPairs; // Best case: each pair matched in one try
    int score = (perfectMoves * 100) ~/ moves;
    return score.clamp(0, 100);
  }
  
  // Get star rating based on performance
  static int getStarRating(int moves, int totalPairs) {
    int perfectMoves = totalPairs;
    double efficiency = perfectMoves / moves;
    
    if (efficiency >= 0.9) return 3; // 3 stars
    if (efficiency >= 0.7) return 2; // 2 stars
    return 1; // 1 star
  }
  
  // Format time
  static String formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
  
  // Get difficulty name
  static String getDifficultyName(int gridSize) {
    switch (gridSize) {
      case GameConstants.easyGridSize:
        return 'Easy';
      case GameConstants.mediumGridSize:
        return 'Medium';
      case GameConstants.hardGridSize:
        return 'Hard';
      default:
        return 'Custom';
    }
  }
  
  // Get encouragement message based on performance
  static String getEncouragementMessage(int stars) {
    switch (stars) {
      case 3:
        return 'Amazing! Perfect memory! 🌟';
      case 2:
        return 'Great job! Keep it up! 🎉';
      case 1:
        return 'Good try! Practice makes perfect! 💪';
      default:
        return 'You completed the game! 🎊';
    }
  }
}

// Predefined color schemes for different themes
class ThemeColors {
  static const Map<String, List<Color>> themes = {
    'purple': [Color(0xFF9C27B0), Color(0xFFE1BEE7)],
    'blue': [Color(0xFF2196F3), Color(0xFFBBDEFB)],
    'green': [Color(0xFF4CAF50), Color(0xFFC8E6C9)],
    'orange': [Color(0xFFFF9800), Color(0xFFFFE0B2)],
    'pink': [Color(0xFFE91E63), Color(0xFFF8BBD0)],
  };
}
