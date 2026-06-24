class KanaLetterModel {
  final int id;
  final String character;
  final String romaji;
  final String bangla;

  /// AnimCJK SVG file
  final String svgFile;

  /// Future support
  final int? strokeCount;

  const KanaLetterModel({
    required this.id,
    required this.character,
    required this.romaji,
    required this.bangla,
    required this.svgFile,
    this.strokeCount,
  });

  factory KanaLetterModel.fromJson(Map<String, dynamic> json) {
    return KanaLetterModel(
      id: json['id'] ?? 0,
      character: json['character'] ?? '',
      romaji: json['romaji'] ?? '',
      bangla: json['bangla'] ?? '',
      svgFile: json['svgFile'] ?? '',
      strokeCount: json['strokeCount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'character': character,
      'romaji': romaji,
      'bangla': bangla,
      'svgFile': svgFile,
      'strokeCount': strokeCount,
    };
  }
}