import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/lesson_mock_controller.dart';
import 'package:japanise_language/presentation/ui/screens/lesson_mock_test/mock_exam_screen.dart';
import 'package:japanise_language/presentation/ui/utils/app_colors.dart';

class MockInstructionScreen extends GetView<LessonMockController> {
  const MockInstructionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final lesson = controller.currentLesson.value;

      if (lesson == null) {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      }

      final totalQuestions = lesson.sections.fold<int>(
        0,
            (sum, section) => sum + section.questionCount,
      );

      final totalMinutes = lesson.sections.fold<int>(
        0,
            (sum, section) => sum + (section.timeLimit ~/ 60),
      );

      return Scaffold(
        appBar: AppBar(
          title: Text(lesson.title),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Lesson Overview',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 20),

              ...lesson.sections.map(
                    (section) => _SectionCard(section: section),
              ),

              const SizedBox(height: 24),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [

                      _infoRow(
                        "Total Questions",
                        totalQuestions.toString(),
                      ),

                      _infoRow(
                        "Total Marks",
                        lesson.totalMarks.toString(),
                      ),

                      _infoRow(
                        "Pass Mark",
                        lesson.overallPassMark.toString(),
                      ),

                      _infoRow(
                        "Total Time",
                        "$totalMinutes Minutes",
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Card(
                color: Colors.orange.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Important Instructions",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text("• Each question has only one correct answer."),
                      SizedBox(height: 6),

                      Text("• You cannot return to the previous section."),
                      SizedBox(height: 6),

                      Text("• Timer starts immediately after pressing Start."),
                      SizedBox(height: 6),

                      Text("• Test will auto submit when time expires."),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.themeColor,
                  ),
                  onPressed: () {

                    Get.off(() => const MockExamScreen());

                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text(
                    "Start Test",
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      );
    });
  }

  static Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(title)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.section,
  });

  final dynamic section;

  @override
  Widget build(BuildContext context) {
    IconData icon;

    switch (section.id) {
      case 1:
        icon = Icons.translate;
        break;
      case 2:
        icon = Icons.school;
        break;
      default:
        icon = Icons.menu_book;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [

            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.themeColor.withOpacity(.1),
              child: Icon(
                icon,
                color: AppColors.themeColor,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    section.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(section.titleJapanese),

                  const SizedBox(height: 10),

                  Text("Questions : ${section.questionCount}"),
                  Text("Time : ${section.timeLimit ~/ 60} Minutes"),
                  Text("Marks : ${section.questionCount * section.markPerQuestion}"),
                  Text("Pass : ${section.passMark}"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}