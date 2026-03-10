import 'package:flutter/foundation.dart';
import 'package:memory_card_game/sound_manager.dart';
import 'dart:math';

import 'core/constants/game_settings.dart';
import 'memory_card.dart';

class GameProvider extends ChangeNotifier {
  List<MemoryCard> _cards = [];
  List<int> _flippedIndices = [];
  int _moves = 0;
  int _matchedPairs = 0;
  bool _canFlip = true;
  int _gridSize = 4; // 4x4 = 16 cards (8 pairs)
  GameSettings _settings = const GameSettings();

  // Sound manager
  final SoundManager soundManager = SoundManager();

  // Getters
  List<MemoryCard> get cards => _cards;
  int get moves => _moves;
  int get matchedPairs => _matchedPairs;
  int get totalPairs => (_gridSize * _gridSize) ~/ 2;
  bool get isGameComplete => _matchedPairs == totalPairs;
  int get gridSize => _gridSize;
  bool get isSoundEnabled => soundManager.isSoundEnabled;
  GameSettings get settings => _settings;

  // Sample image assets - replace with your actual images
  // We have 20 unique images, enough for hard mode (18 pairs needed)
  final List<String> _availableImages = [
    'assets/images/cat.png',
    'assets/images/dog.png',
    'assets/images/elephant.png',
    'assets/images/lion.png',
    'assets/images/monkey.png',
    'assets/images/panda.png',
    'assets/images/rabbit.png',
    'assets/images/tiger.png',
    'assets/images/bear.png',
    'assets/images/fox.png',
    'assets/images/giraffe.png',
    'assets/images/zebra.png',
    'assets/images/koala.png',
    'assets/images/penguin.png',
    'assets/images/owl.png',
    'assets/images/dolphin.png',
    'assets/images/horse.png',
    'assets/images/pig.png',
    'assets/images/cow.png',
    'assets/images/sheep.png',
    'assets/images/chicken.png',
    'assets/images/duck.png',
    'assets/images/frog.png',
    'assets/images/turtle.png',
    'assets/images/butterfly.png',
  ];

  // Initialize game
  void initGame({int gridSize = 4}) {
    _gridSize = gridSize;
    _moves = 0;
    _matchedPairs = 0;
    _flippedIndices.clear();
    _canFlip = true;

    // Calculate number of pairs needed
    int pairsNeeded = (_gridSize * _gridSize) ~/ 2;

    // Debug print
    if (kDebugMode) {
      print('Initializing game: Grid ${_gridSize}x${_gridSize}, Pairs needed: $pairsNeeded');
      print('Available images: ${_availableImages.length}');
    }

    // Select random images - ensure we have enough unique images
    List<String> selectedImages = [];
    List<String> shuffledImages = List.from(_availableImages)..shuffle();

    // If we need more pairs than available images, we'll reuse some
    // But this should not happen with 25 images available
    if (pairsNeeded > shuffledImages.length) {
      // Duplicate the list until we have enough
      while (selectedImages.length < pairsNeeded) {
        selectedImages.addAll(shuffledImages);
      }
      selectedImages = selectedImages.sublist(0, pairsNeeded);
    } else {
      selectedImages = shuffledImages.sublist(0, pairsNeeded);
    }

    // Create pairs of cards
    _cards = [];
    for (int i = 0; i < pairsNeeded; i++) {
      _cards.add(MemoryCard(id: i, imageAsset: selectedImages[i]));
      _cards.add(MemoryCard(id: i, imageAsset: selectedImages[i]));
    }
    soundManager.playBackgroundMusic();

    // Shuffle cards
    _cards.shuffle(Random());

    if (kDebugMode) {
      print('Game initialized: Total cards: ${_cards.length}');
    }

    notifyListeners();

  }

  // Flip card logic
  void flipCard(int index) {
    if (!_canFlip ||
        _cards[index].isFlipped ||
        _cards[index].isMatched ||
        _flippedIndices.length >= 2) {
      return;
    }

    // Play flip sound
    soundManager.playEffect('flip');

    // Flip the card
    _cards[index] = _cards[index].copyWith(isFlipped: true);
    _flippedIndices.add(index);

    // Play animal sound when card is flipped
    soundManager.playAnimalSound(_cards[index].imageAsset);

    notifyListeners();

    // Check if two cards are flipped
    if (_flippedIndices.length == 2) {
      _moves++;
      _canFlip = false;

      // Check for match after a delay
      Future.delayed(const Duration(milliseconds: 1000), () {
        _checkMatch();
      });
    }
  }

  // Check if flipped cards match
  void _checkMatch() {
    int index1 = _flippedIndices[0];
    int index2 = _flippedIndices[1];

    if (_cards[index1].id == _cards[index2].id) {
      // Match found!
      _cards[index1] = _cards[index1].copyWith(isMatched: true);
      _cards[index2] = _cards[index2].copyWith(isMatched: true);
      _matchedPairs++;

      // Play match sound
      soundManager.playEffect('match');

      // Check if game is complete
      if (isGameComplete) {
        soundManager.playEffect('win');
      }
    } else {
      // No match - flip back
      _cards[index1] = _cards[index1].copyWith(isFlipped: false);
      _cards[index2] = _cards[index2].copyWith(isFlipped: false);

      // Play wrong sound
      soundManager.playEffect('wrong');
    }

    _flippedIndices.clear();
    _canFlip = true;
    notifyListeners();
  }

  // Reset game
  void resetGame() {
    initGame(gridSize: _gridSize);
  }

  // Change difficulty
  void setDifficulty(int newGridSize) {
    initGame(gridSize: newGridSize);
  }

  // Toggle sound on/off
  void toggleSound() {
    soundManager.toggleSound();
    notifyListeners();
  }

  // Toggle show animal names
  void toggleShowNames() {
    _settings = _settings.copyWith(showAnimalNames: !_settings.showAnimalNames);
    notifyListeners();
  }

  // Toggle uppercase/proper case
  void toggleUppercase() {
    _settings = _settings.copyWith(useUppercase: !_settings.useUppercase);
    notifyListeners();
  }

  // Cleanup
  @override
  void dispose() {
    soundManager.dispose();
    super.dispose();
  }
}