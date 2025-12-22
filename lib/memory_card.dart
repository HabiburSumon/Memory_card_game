class MemoryCard {
  final int id;
  final String imageAsset;
  bool isFlipped;
  bool isMatched;

  MemoryCard({
    required this.id,
    required this.imageAsset,
    this.isFlipped = false,
    this.isMatched = false,
  });

  MemoryCard copyWith({
    int? id,
    String? imageAsset,
    bool? isFlipped,
    bool? isMatched,
  }) {
    return MemoryCard(
      id: id ?? this.id,
      imageAsset: imageAsset ?? this.imageAsset,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}
