import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:japanise_language/presentation/state_holders/vocabulary_controller.dart';

import 'vocabulary_detail_screen.dart';

class VocabularyDayScreen
    extends GetView<VocabularyController> {

  const VocabularyDayScreen({
    super.key,
    required this.level,
    required this.week,
  });

  final String level;
  final int week;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '$level Vocabulary - Week $week',
        ),
        centerTitle: true,
      ),

      body: Obx(() {
        if (controller.isLoading.value &&
            controller.days.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.days.isEmpty) {
          return const Center(
            child: Text('No vocabulary days found'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.days.length,

          itemBuilder: (context, index) {
            final day = controller.days[index];

            return Card(
              margin: const EdgeInsets.only(
                bottom: 12,
              ),

              child: ListTile(
                leading: CircleAvatar(
                  child: Text(
                    '${day.day}',
                  ),
                ),

                title: Text(
                  day.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                subtitle: Text(
                  'Day ${day.day}',
                ),

                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                ),

                onTap: () async {
                  await controller.loadLessonByFile(
                    level: level.toLowerCase(),
                    fileName:
                    'week_$week/${day.file}',
                  );

                  Get.to(
                        () => const VocabularyDetailScreen(),
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}