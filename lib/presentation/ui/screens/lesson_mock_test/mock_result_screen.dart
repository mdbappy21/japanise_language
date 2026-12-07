import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/mock_exam_controller.dart';
import 'package:japanise_language/presentation/ui/screens/lesson_mock_test/mock_exam_screen.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/result_score_card.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/result_section_card.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/result_summary_card.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/review_question_tile.dart';

class MockResultScreen extends GetView<MockExamController> {
  const MockResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lesson = controller.lesson;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Mock Test Result'),
        actions: [
          IconButton(onPressed: (){
            Get.until((route) => route.isFirst);
          }, icon: const Icon(Icons.home)),
          const SizedBox(width: 8)
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// Overall Result
          const ResultSummaryCard(),

          const SizedBox(height: 20),

          /// Score Summary
          const ResultScoreCard(),

          const SizedBox(height: 20),

          /// Section Results
          ...List.generate(
            lesson.sections.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ResultSectionCard(sectionIndex: index),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Question Review',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          ...List.generate(lesson.sections.length, (sectionIndex) {
            final section = lesson.sections[sectionIndex];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 18, bottom: 10),
                  child: Text(
                    section.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),

                ...List.generate(
                  section.questions.length,
                  (questionIndex) => ReviewQuestionTile(
                    sectionIndex: sectionIndex,
                    questionIndex: questionIndex,
                  ),
                ),
              ],
            );
          }),

          const SizedBox(height: 30),

          Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    controller.resetExam();

                    Get.off(() => const MockExamScreen());
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("Retake Test"),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.until((route) => route.isFirst);
                  },
                  icon: const Icon(Icons.home),
                  label: const Text("Back To Home"),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
