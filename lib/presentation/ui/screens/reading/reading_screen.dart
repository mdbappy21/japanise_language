import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/reading/reading_lesson_model.dart';
import 'package:japanise_language/presentation/state_holders/reading_controller.dart';
import 'package:japanise_language/presentation/ui/screens/reading/reading_detail_screen.dart';

class ReadingScreen extends StatefulWidget {
  final String level;

  const ReadingScreen({
    super.key,
    required this.level,
  });

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  late final ReadingController controller;

  @override
  void initState() {
    super.initState();

    controller = Get.find<ReadingController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadLessons(widget.level);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.level.toUpperCase()} Reading'),
        centerTitle: true,
      ),
      body: GetBuilder<ReadingController>(
        builder: (_) {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (controller.lessons.isEmpty) {
            return const Center(
              child: Text(
                'No Reading Lessons Found',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.lessons.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: .95,
            ),
            itemBuilder: (_, index) {
              final lesson = controller.lessons[index];

              return _LessonCard(
                lesson: lesson,
              );
            },
          );
        },
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final ReadingLessonModel lesson;

  const _LessonCard({
    required this.lesson,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Get.to(
              () => ReadingDetailScreen(
            lesson: lesson,
          ),
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 22,
                child: Text(
                  '${lesson.id}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Spacer(),

              Text(
                lesson.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                lesson.level.toUpperCase(),
                style: TextStyle(
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}