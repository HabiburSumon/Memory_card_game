class GameSettings {
  final bool showAnimalNames;
  final bool useUppercase;
  final bool soundEnabled;

  const GameSettings({
    this.showAnimalNames = true,
    this.useUppercase = true,
    this.soundEnabled = true,
  });

  GameSettings copyWith({
    bool? showAnimalNames,
    bool? useUppercase,
    bool? soundEnabled,
  }) {
    return GameSettings(
      showAnimalNames: showAnimalNames ?? this.showAnimalNames,
      useUppercase: useUppercase ?? this.useUppercase,
      soundEnabled: soundEnabled ?? this.soundEnabled,
    );
  }
}