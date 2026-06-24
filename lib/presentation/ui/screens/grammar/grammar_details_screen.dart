import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/grammar_controller.dart';

class GrammarDetailScreen extends GetView<GrammarController> {
  const GrammarDetailScreen({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: Obx(() {
        final lesson = controller.lesson.value;

        if (lesson == null) {
          return const Center(
            child: Text('No Lesson Data'),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Text(
              "${lesson.title} (${lesson.subtitle}) এর ব্যাখ্যা",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            ...lesson.rules.map(
                  (rule) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Material(
                  color: const Color(0xff184D47),
                  borderRadius: BorderRadius.circular(12),
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),

                      collapsedIconColor: Colors.white,
                      iconColor: Colors.white,

                      collapsedTextColor: Colors.white,
                      textColor: Colors.white,

                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rule.ruleTitle,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),

                          if (rule.shortMeaning.isNotEmpty)
                            Text(
                              rule.shortMeaning,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),

                      children: [
                        Container(
                          width: double.infinity,
                          color: Colors.white,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              /// Meaning
                              if (rule.content.meaning.isNotEmpty) ...[
                                const Text(
                                  "অর্থ",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(rule.content.meaning),
                                const SizedBox(height: 16),
                              ],

                              /// Structure
                              if (rule.content.structure.isNotEmpty) ...[
                                const Text(
                                  "গঠন (Structure)",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(rule.content.structure),
                                const SizedBox(height: 16),
                              ],

                              /// Explanation
                              if (rule.content.explanation.isNotEmpty) ...[
                                const Text(
                                  "ব্যাখ্যা",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                ...rule.content.explanation.map(
                                      (item) => Padding(
                                    padding:
                                    const EdgeInsets.only(
                                      bottom: 6,
                                    ),
                                    child: Text(
                                      "• $item",
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 16),
                              ],

                              /// Notes
                              if (rule.content.notes.isNotEmpty) ...[
                                const Text(
                                  "নোট",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                ...rule.content.notes.map(
                                      (item) => Padding(
                                    padding:
                                    const EdgeInsets.only(
                                      bottom: 6,
                                    ),
                                    child: Text(
                                      "⚠ $item",
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 16),
                              ],

                              /// Examples
                              if (rule.content.examples.isNotEmpty) ...[
                                const Text(
                                  "উদাহরণ",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                ...rule.content.examples.map(
                                      (example) => Container(
                                    width: double.infinity,
                                    margin:
                                    const EdgeInsets.only(
                                      bottom: 10,
                                    ),
                                    padding:
                                    const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color:
                                      Colors.grey.shade100,
                                      borderRadius:
                                      BorderRadius.circular(
                                        8,
                                      ),
                                      border: Border.all(
                                        color: Colors.grey
                                            .shade300,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                      children: [
                                        Text(
                                          example.jp,
                                          style:
                                          const TextStyle(
                                            fontSize: 16,
                                            fontWeight:
                                            FontWeight
                                                .bold,
                                          ),
                                        ),

                                        if (example.romaji
                                            .isNotEmpty) ...[
                                          const SizedBox(
                                            height: 4,
                                          ),
                                          Text(
                                            example.romaji,
                                            style:
                                            TextStyle(
                                              color: Colors
                                                  .grey
                                                  .shade700,
                                              fontStyle:
                                              FontStyle
                                                  .italic,
                                            ),
                                          ),
                                        ],

                                        const SizedBox(
                                          height: 6,
                                        ),

                                        Text(
                                          example.bn,
                                          style:
                                          const TextStyle(
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}