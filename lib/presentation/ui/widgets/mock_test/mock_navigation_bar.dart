import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/mock_exam_controller.dart';
import 'package:japanise_language/presentation/ui/utils/app_colors.dart';

class MockNavigationBar extends GetView<MockExamController> {
  const MockNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MockExamController>(
      builder: (controller) {
        final isLast = controller.isLastQuestion;

        return SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: controller.isFirstQuestion
                        ? null
                        : controller.previousQuestion,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Previous"),
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.themeColor,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (isLast) {
                        _showSubmitDialog(context);
                      } else {
                        controller.nextQuestion();
                      }
                    },
                    icon: Icon(
                      isLast ? Icons.check_circle : Icons.arrow_forward,
                    ),
                    label: Text(isLast ? "Submit Section" : "Next"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSubmitDialog(BuildContext context) {
    final isLastSection =
        controller.currentSectionIndex.value ==
        controller.lesson.sections.length - 1;

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(isLastSection ? "Finish Exam?" : "Submit Section?"),
        content: Text(
          isLastSection
              ? "You are about to finish the exam.\n\nYou won't be able to change your answers afterwards."
              : "After submitting this section, you cannot return to it.\n\nDo you want to continue?",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.themeColor,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Get.back();

              controller.submitSection();
            },
            child: Text(isLastSection ? "Finish" : "Continue"),
          ),
        ],
      ),
    );
  }
}
