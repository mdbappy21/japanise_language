import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/vocabulary_controller.dart';
import 'package:japanise_language/presentation/ui/widgets/flashcard_widget.dart';
import 'package:japanise_language/presentation/ui/widgets/vocabulary_table.dart';

class VocabularyDetailScreen extends GetView<VocabularyController> {
  const VocabularyDetailScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vocabulary"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final lesson = controller.selectedLesson.value;

        if (lesson == null) {
          return const Center(
            child: Text(
              "Lesson not found",
            ),
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                /// Flash Card
                FlashCardWidget(
                  words: lesson.words,
                ),

                const SizedBox(height: 20),

                Text(
                  "All Vocabulary (${lesson.words.length})",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                ExpansionTile(
                  title: Text(
                    "${lesson.title} এর গুরুত্বপূর্ণ শব্দার্থসমূহ দেখুন",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  backgroundColor: const Color(0xFF0F4C45),
                  collapsedBackgroundColor: const Color(0xFF0F4C45),
                  iconColor: Colors.white,
                  collapsedIconColor: Colors.white,
                  children: [
                    VocabularyTable(
                      words: lesson.words,
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}