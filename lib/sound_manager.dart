import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class SoundManager {
  // Audio players
  final AudioPlayer _effectPlayer = AudioPlayer();
  final AudioPlayer _animalPlayer = AudioPlayer();
  final AudioPlayer _backgroundPlayer = AudioPlayer();

  bool _soundEnabled = true;

  // Sound effects mapping
  final Map<String, String> _animalSounds = {
    'cat': 'sounds/animals/cat.mp3',
    'dog': 'sounds/animals/dog.mp3',
    'elephant': 'sounds/animals/elephant.mp3',
    'lion': 'sounds/animals/lion.mp3',
    'monkey': 'sounds/animals/monkey.mp3',
    'panda': 'sounds/animals/panda.mp3',
    'rabbit': 'sounds/animals/rabbit.mp3',
    'tiger': 'sounds/animals/tiger.mp3',
    'bear': 'sounds/animals/bear.mp3',
    'fox': 'sounds/animals/fox.mp3',
    'giraffe': 'sounds/animals/giraffe.mp3',
    'zebra': 'sounds/animals/zebra.mp3',
    'koala': 'sounds/animals/koala.mp3',
    'penguin': 'sounds/animals/penguin.mp3',
    'owl': 'sounds/animals/owl.mp3',
    'dolphin': 'sounds/animals/dolphin.mp3',
    'horse': 'sounds/animals/horse.mp3',
    'pig': 'sounds/animals/pig.mp3',
    'cow': 'sounds/animals/cow.mp3',
    'sheep': 'sounds/animals/sheep.mp3',
    'chicken': 'sounds/animals/chicken.mp3',
    'duck': 'sounds/animals/duck.mp3',
    'frog': 'sounds/animals/frog.mp3',
    'turtle': 'sounds/animals/turtle.mp3',
    'butterfly': 'sounds/animals/butterfly.mp3',
  };

  // Game sound effects
  final Map<String, String> _gameSounds = {
    'flip': 'sounds/effects/flip.mp3',
    'match': 'sounds/effects/match.mp3',
    'wrong': 'sounds/effects/wrong.mp3',
    'win': 'sounds/effects/win.mp3',
    'click': 'sounds/effects/click.mp3',
  };

  // Getter for sound state
  bool get isSoundEnabled => _soundEnabled;

  // Toggle sound on/off
  void toggleSound() {
    _soundEnabled = !_soundEnabled;
    if (!_soundEnabled) {
      stopBackgroundMusic();
      stopAll();
    }
  }

  // Play animal sound based on image name
  Future<void> playAnimalSound(String imagePath) async {
    if (!_soundEnabled) return;

    try {
      // Extract animal name from path (e.g., 'assets/images/cat.png' -> 'cat')
      String animalName = imagePath
          .split('/')
          .last
          .replaceAll('.png', '')
          .toLowerCase();

      if (_animalSounds.containsKey(animalName)) {
        await _animalPlayer.stop();
        await _animalPlayer.play(AssetSource(_animalSounds[animalName]!));

        if (kDebugMode) {
          print('Playing sound: $animalName');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error playing animal sound: $e');
      }
    }
  }

  // Play game effect sound
  Future<void> playEffect(String effectName) async {
    if (!_soundEnabled) return;

    try {
      if (_gameSounds.containsKey(effectName)) {
        await _effectPlayer.stop();
        await _effectPlayer.play(AssetSource(_gameSounds[effectName]!));
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error playing effect: $e');
      }
    }
  }

  // Play background music
  Future<void> playBackgroundMusic() async {
    if (!_soundEnabled) return;

    try {
      await _backgroundPlayer.setReleaseMode(ReleaseMode.loop);
      await _backgroundPlayer.setVolume(0.3); // Lower volume for background
      await _backgroundPlayer.play(AssetSource('sounds/music/background.mp3'));
      print('Playing background music');
    } catch (e) {
      if (kDebugMode) {
        print('Error playing background music: $e');
      }
    }
  }

  // Stop background music
  Future<void> stopBackgroundMusic() async {
    await _backgroundPlayer.stop();
  }

  // Stop all sounds
  Future<void> stopAll() async {
    await _effectPlayer.stop();
    await _animalPlayer.stop();
    await _backgroundPlayer.stop();
  }

  // Dispose audio players
  void dispose() {
    _effectPlayer.dispose();
    _animalPlayer.dispose();
    _backgroundPlayer.dispose();
  }

  // Preload sounds for better performance
  Future<void> preloadSounds() async {
    try {
      // Preload common effects
      for (var sound in _gameSounds.values) {
        await _effectPlayer.setSource(AssetSource(sound));
      }

      if (kDebugMode) {
        print('Sounds preloaded successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error preloading sounds: $e');
      }
    }
  }
}