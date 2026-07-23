import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/lesson_mock_controller.dart';
import 'package:japanise_language/presentation/ui/screens/lesson_mock_test/mock_instruction_screen.dart';
import 'package:japanise_language/presentation/ui/utils/app_colors.dart';

class LessonMockScreen extends GetView<LessonMockController> {
  const LessonMockScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
              () => Text(
            '${controller.currentLevel.value.toUpperCase()} Lesson Mock Test',
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),

          Obx(
                () => Text(
              'মোট ${controller.totalLessons.value}টি লেসন',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Expanded(
            child: Obx(
                  () => GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.totalLessons.value,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.35,
                ),
                itemBuilder: (_, index) {
                  final lessonId = index + 1;

                  return _LessonCard(
                    lessonId: lessonId,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonCard extends GetView<LessonMockController> {
  const _LessonCard({
    required this.lessonId,
  });

  final int lessonId;

  @override
  Widget build(BuildContext context) {
    final locked =
    !controller.canAccessLesson(lessonId);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () async {
        final ok =
        await controller.openLesson(lessonId);

        if (ok) {
          Get.to(
                () => const MockInstructionScreen(),
          );
        } else {
          Get.snackbar(
            'Premium',
            'Unlock Premium to access this lesson.',
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.themeColor.withOpacity(.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.themeColor.withOpacity(.2),
          ),
        ),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Icon(
              locked
                  ? Icons.lock
                  : Icons.quiz_outlined,
              size: 36,
              color: locked
                  ? Colors.grey
                  : AppColors.themeColor,
            ),

            const SizedBox(height: 12),

            Text(
              'Lesson ${lessonId.toString().padLeft(2, '0')}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              locked ? 'Premium' : 'Start Test',
              style: TextStyle(
                color: locked
                    ? Colors.grey
                    : AppColors.themeColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}