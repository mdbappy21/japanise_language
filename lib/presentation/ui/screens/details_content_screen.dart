import 'package:flutter/material.dart';
import 'package:japanise_language/data/model/content_page_data.dart';
import 'package:japanise_language/presentation/ui/screens/content_screen.dart';
import 'package:japanise_language/presentation/ui/screens/kana_lesson_screen.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';

class DetailsContentScreen extends StatelessWidget {
  final ContentType contentType;
  final LessonItem lessonItem;

  const DetailsContentScreen({
    super.key,
    required this.contentType,
    required this.lessonItem,
  });

  @override
  Widget build(BuildContext context) {
    if (contentType == ContentType.hiraganaKatakana) {
      return KanaLessonScreen(lessonItem: lessonItem);
    }

    return Scaffold(
      appBar: const CustomAppBar(),
      body: Center(
        child: Text(
          lessonItem.title,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}