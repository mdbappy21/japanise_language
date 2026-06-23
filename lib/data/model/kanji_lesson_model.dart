import 'package:japanise_language/data/model/kanji_model.dart';

class KanjiLessonModel {
  final int lessonId;
  final String title;
  final List<KanjiModel> kanjis;

  KanjiLessonModel({
    required this.lessonId,
    required this.title,
    required this.kanjis,
  });

  factory KanjiLessonModel.fromJson(Map<String, dynamic> json) {
    print(json.runtimeType);
    print(json['kanjis'].runtimeType);
    print(json['kanjis']);

    return KanjiLessonModel(
      lessonId: json['lessonId'],
      title: json['title'],
      kanjis: (json['kanjis'] as List)
          .map((e) => KanjiModel.fromJson(e))
          .toList(),
    );
  }
}