import 'package:flutter/material.dart';
import 'package:japanise_language/data/model/kanji/kanji_weeks_model.dart';

class KanjiWeekCard extends StatelessWidget {
  const KanjiWeekCard({
    super.key,
    required this.week,
    required this.onTap,
  });

  final KanjiWeekItemModel week;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                child: Text(
                  "${week.week}",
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
                      week.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      week.theme,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    Text(week.themeEn),

                    Text(week.themeBn),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Chip(
                          label: Text(
                            "${week.lessonCount} Days",
                          ),
                        ),

                        const SizedBox(width: 8),

                        Chip(
                          label: Text(
                            "${week.kanjiCount} Kanji",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
      ),
    );
  }
}