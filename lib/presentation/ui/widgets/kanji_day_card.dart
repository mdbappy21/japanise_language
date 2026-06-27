import 'package:flutter/material.dart';
import 'package:japanise_language/data/model/kanji/kanji_day_model.dart';

class KanjiDayCard extends StatelessWidget {
  const KanjiDayCard({
    super.key,
    required this.day,
    required this.onTap,
  });

  final KanjiDayModel day;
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
                  "${day.day}",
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
                      day.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(day.titleEn),

                    Text(day.titleBn),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Chip(
                          label: Text(
                            "${day.kanjiCount} Kanji",
                          ),
                        ),

                        const SizedBox(width: 8),

                        Chip(
                          label: Text(
                            "${day.kanjiStart} - ${day.kanjiEnd}",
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