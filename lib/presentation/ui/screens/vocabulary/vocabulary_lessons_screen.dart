import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/vocabulary_controller.dart';
import 'vocabulary_detail_screen.dart';

class VocabularyLessonsScreen extends GetView<VocabularyController> {
  const VocabularyLessonsScreen({super.key, required this.level});
  final String level;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$level Vocabulary"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value &&
            controller.lessons.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Text(
                    "মোট ${controller.lessons.length}টি লেসন",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(
                  left: 12,right: 12,bottom: 32
                ),
                itemCount: controller.lessons.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.15,
                ),
                itemBuilder: (context, index) {
                  final lesson = controller.lessons[index];

                  return InkWell(
                    borderRadius:
                    BorderRadius.circular(20),

                    onTap: () async {

                      await controller.loadLessonByFile(fileName: lesson.file, level: lesson.level);

                      Get.to(
                            () => const VocabularyDetailScreen(),
                      );
                    },

                    child: Container(
                      padding:
                      const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.circular(20),

                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],

                        border: Border(
                          left: BorderSide(
                            width: 4,
                            color:
                            Colors.green.shade700,
                          ),
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration:
                            BoxDecoration(
                              color:
                              Colors.grey.shade200,
                              borderRadius:
                              BorderRadius.circular(8),
                            ),
                            child: Text(
                              "L-${lesson.lesson.toString().padLeft(2, '0')}",
                              style:
                              const TextStyle(
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          const Spacer(),

                          Text(
                            lesson.title,
                            style:
                            const TextStyle(
                              fontSize: 18,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            lesson.subtitle,
                            maxLines: 2,
                            overflow:
                            TextOverflow.ellipsis,
                            style:
                            const TextStyle(
                              fontSize: 13,
                            ),
                          ),

                          const Spacer(),

                          const Align(
                            alignment:
                            Alignment.bottomRight,
                            child: Icon(
                              Icons.arrow_forward_ios,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}