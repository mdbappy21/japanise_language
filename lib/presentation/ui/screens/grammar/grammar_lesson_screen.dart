import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/grammar_controller.dart';
import 'package:japanise_language/presentation/ui/screens/grammar/grammar_details_screen.dart';

class GrammarLessonsScreen extends GetView<GrammarController> {
  const GrammarLessonsScreen({
    super.key,
    required this.level,
  });

  final String level;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$level Grammar Lesson'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.lessons.isEmpty) {
          return const Center(
            child: Text('No Grammar Lessons Found'),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'মোট ${controller.lessons.length} লেসন • ব্যাকরণ',
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            ),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                itemCount: controller.lessons.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.15,
                ),
                itemBuilder: (context, index) {
                  final lesson =
                  controller.lessons[index];

                  return InkWell(
                    borderRadius:
                    BorderRadius.circular(18),
                    onTap: () async {
                      await controller.loadLesson(
                        level: level.toLowerCase(),
                        fileName: lesson.file,
                      );

                      Get.to(
                            () => GrammarDetailScreen(
                          title: lesson.title,
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        border: Border(
                          left: BorderSide(
                            color:
                            Colors.teal.shade700,
                            width: 4,
                          ),
                        ),
                      ),
                      padding:
                      const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: [
                              Container(
                                padding:
                                const EdgeInsets
                                    .symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration:
                                BoxDecoration(
                                  color: Colors
                                      .grey.shade100,
                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                      6),
                                ),
                                child: Text(
                                  'L-${lesson.lesson.toString().padLeft(2, '0')}',
                                  style:
                                  const TextStyle(
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Text(
                                '第${lesson.lesson.toString().padLeft(2, '0')}課',
                                style:
                                TextStyle(
                                  color: Colors
                                      .grey.shade600,
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                            height: 18,
                          ),

                          Text(
                            lesson.title,
                            style:
                            const TextStyle(
                              fontSize: 20,
                              fontWeight:
                              FontWeight.bold,
                              color:
                              Color(0xFF0B5563),
                            ),
                          ),

                          const SizedBox(
                            height: 8,
                          ),

                          Text(
                            lesson.subtitle,
                            maxLines: 2,
                            overflow:
                            TextOverflow
                                .ellipsis,
                            style:
                            TextStyle(
                              color: Colors
                                  .grey.shade700,
                            ),
                          ),

                          const Spacer(),

                          Align(
                            alignment:
                            Alignment.centerRight,
                            child: Icon(
                              Icons
                                  .arrow_forward_ios,
                              size: 16,
                              color: Colors
                                  .grey.shade400,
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