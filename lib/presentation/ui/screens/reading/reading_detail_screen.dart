import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/reading/reading_lesson_model.dart';
import 'package:japanise_language/presentation/state_holders/reading_controller.dart';


class ReadingDetailScreen extends StatefulWidget {
  final ReadingLessonModel lesson;

  const ReadingDetailScreen({
    super.key,
    required this.lesson,
  });

  @override
  State<ReadingDetailScreen> createState() => _ReadingDetailScreenState();
}

class _ReadingDetailScreenState extends State<ReadingDetailScreen> {
  late final ReadingController controller;

  @override
  void initState() {
    super.initState();

    controller = Get.find<ReadingController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadLesson(widget.lesson.lessonFile);
    });
  }

  @override
  void dispose() {
    controller.clearLesson();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title),
        centerTitle: true,
      ),
      body: GetBuilder<ReadingController>(
        builder: (_) {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final lesson = controller.lesson;

          if (lesson == null) {
            return const Center(
              child: Text("Lesson not found"),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Header
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          child: Text(
                            lesson.id.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                lesson.title,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Text(
                                lesson.level.toUpperCase(),
                                style: TextStyle(
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// Japanese
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "🇯🇵 Japanese",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: SelectableText(
                                lesson.japanese,
                                style: const TextStyle(
                                  fontSize: 19,
                                  height: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "🇧🇩 বাংলা অর্থ",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: SelectableText(
                                lesson.bangla,
                                style: const TextStyle(
                                  fontSize: 18,
                                  height: 1.8,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }
}