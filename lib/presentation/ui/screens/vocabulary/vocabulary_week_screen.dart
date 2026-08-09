import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:japanise_language/presentation/state_holders/vocabulary_controller.dart';
import 'package:japanise_language/presentation/ui/screens/vocabulary/vocabulary_day_screen.dart';

class VocabularyWeekScreen
    extends GetView<VocabularyController> {

  const VocabularyWeekScreen({
    super.key,
    required this.level,
  });

  final String level;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$level Vocabulary'),
        centerTitle: true,
      ),

      body: Obx(() {
        if (controller.isLoading.value &&
            controller.weeks.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.weeks.isEmpty) {
          return const Center(
            child: Text('No vocabulary weeks found'),
          );
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'মোট ${controller.weeks.length}টি সপ্তাহ',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                itemCount: controller.weeks.length,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.15,
                ),

                itemBuilder: (context, index) {
                  final week = controller.weeks[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(20),

                    onTap: () async {
                      await controller.loadDays(
                        level: level.toLowerCase(),
                        weekFile: week.file,
                      );

                      Get.to(() => VocabularyDayScreen(level: level,week: week.week));
                    },

                    child: Container(
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),

                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],

                        border: const Border(
                          left: BorderSide(
                            width: 4,
                            color: Colors.green,
                          ),
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius:
                              BorderRadius.circular(8),
                            ),

                            child: Text(
                              'W-${week.week.toString().padLeft(2, '0')}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const Spacer(),

                          Text(
                            week.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            week.themeBn,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          const Spacer(),

                          const Align(
                            alignment: Alignment.bottomRight,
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