import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/mock_exam_controller.dart';
import 'package:japanise_language/presentation/ui/widgets/mock_test/mock_option_tile.dart';

class MockQuestionCard extends GetView<MockExamController> {
  const MockQuestionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MockExamController>(
      builder: (controller) {
        final question = controller.currentQuestion;

        return Card(
          elevation: 2,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(.1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    'Question ${controller.currentQuestionIndex.value + 1}',
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  question.question,
                  style: const TextStyle(
                    fontSize: 20,
                    height: 1.6,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 28),

                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: question.options.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, index) {
                    return MockOptionTile(
                      index: index,
                      text: question.options[index],
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}