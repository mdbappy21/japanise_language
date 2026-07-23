import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/mock_exam_controller.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/mock_exam_header.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/mock_navigation_bar.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/mock_question_card.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/reading_passage_card.dart';

class MockExamScreen extends GetView<MockExamController> {
  const MockExamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MockExamController>(
      builder: (controller) {
        final section = controller.currentSection;

        return PopScope(
          canPop: false,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  const MockExamHeader(),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          if (section.passage != null &&
                              section.passage!.isNotEmpty)
                            ReadingPassageCard(
                              passage: section.passage!,
                            ),

                          const SizedBox(height: 16),

                          const MockQuestionCard(),
                        ],
                      ),
                    ),
                  ),

                  const MockNavigationBar(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}