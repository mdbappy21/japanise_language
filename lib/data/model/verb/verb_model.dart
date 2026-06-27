class VerbModel {
  final int id;
  final String japanese;
  final String bangla;
  final String english;

  final String masu;
  final String te;
  final String ta;
  final String nai;
  final String dict;

  final int lesson;

  VerbModel({
    required this.id,
    required this.japanese,
    required this.bangla,
    required this.english,
    required this.masu,
    required this.te,
    required this.ta,
    required this.nai,
    required this.dict,
    required this.lesson,
  });

  factory VerbModel.fromJson(Map<String, dynamic> json) {
    return VerbModel(
      id: json['id'],
      japanese: json['japanese'],
      bangla: json['bangla'],
      english: json['english'],
      masu: json['masu'],
      te: json['te'],
      ta: json['ta'],
      nai: json['nai'],
      dict: json['dict'],
      lesson: json['lesson'],
    );
  }
}