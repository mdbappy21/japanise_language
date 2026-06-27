import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/kanji/kanji_lesson_list_model.dart';
import 'package:japanise_language/presentation/state_holders/kanji_lesson_controller.dart';
import 'package:japanise_language/presentation/ui/screens/kanji/kanji_detail_screen.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';
import 'package:japanise_language/presentation/ui/widgets/lesson_card.dart';

class KanjiLessonScreen extends StatefulWidget {
  const KanjiLessonScreen({
    super.key,
    required this.level,
  });

  final String level;

  @override
  State<KanjiLessonScreen> createState() => _KanjiLessonScreenState();
}

class _KanjiLessonScreenState extends State<KanjiLessonScreen> {
  late final KanjiLessonController _controller;

  @override
  void initState() {
    super.initState();

    _controller = Get.find();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.loadLessons(widget.level.toLowerCase());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),

      body: GetBuilder<KanjiLessonController>(
        builder: (_) {
          if (_controller.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final lessonList = _controller.lessonList;

          if (lessonList == null || lessonList.lessons.isEmpty) {
            return const Center(
              child: Text(
                "No Kanji Lesson Found",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(lessonList),

                const SizedBox(height: 20),

                Expanded(
                  child: GridView.builder(
                    itemCount: lessonList.lessons.length,

                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,

                      crossAxisSpacing: 18,

                      mainAxisSpacing: 20,

                      childAspectRatio: .76,
                    ),

                    itemBuilder: (context, index) {
                      final lesson = lessonList.lessons[index];

                      return LessonCard(
                        lesson: lesson,

                        /// TODO:
                        /// Replace with UserController.isPremium
                        isPremiumUser: false,

                        onTap: () {
                          Get.to(() =>
                              KanjiDetailScreen(
                                level: widget.level,
                                title: lesson.title,
                                file: lesson.file,
                                kanjiCount: lesson.kanjiCount,

                              ),
                          );
                        },

                        onLockedTap: () {
                          Get.snackbar(
                            "Premium Lesson",
                            "Upgrade to Premium to access this lesson.",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(KanjiLessonListModel lessonList,) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${widget.level} Kanji",
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          "${lessonList.totalKanji} Kanji • "
              "${lessonList.totalLessons} Lessons",
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 15,
          ),
        ),

        const SizedBox(height: 12),

        const Divider(),
      ],
    );
  }
}