import 'package:flutter/material.dart';
import 'package:japanise_language/data/model/kanji/kanji_lesson_item_model.dart';
import 'package:japanise_language/presentation/ui/utils/app_colors.dart';

class LessonCard extends StatelessWidget {
  const LessonCard({
    super.key,
    required this.lesson,
    required this.isPremiumUser,
    required this.onTap,
    required this.onLockedTap,
  });

  final KanjiLessonItemModel lesson;
  final bool isPremiumUser;

  final VoidCallback onTap;
  final VoidCallback onLockedTap;

  bool get _isLocked => lesson.locked && !isPremiumUser;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isLocked ? onLockedTap : onTap,

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),

          border: Border(
            top: BorderSide(
              color: _isLocked
                  ? Colors.grey
                  : AppColors.primary,
              width: 5,
            ),
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Row(
                children: [

                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.grey.shade100,

                    child: Icon(
                      Icons.menu_book_rounded,
                      color: _isLocked
                          ? Colors.grey
                          : AppColors.primary,
                    ),
                  ),

                  const Spacer(),

                  if (_isLocked)
                    const Icon(
                      Icons.lock,
                      color: Colors.amber,
                    ),
                ],
              ),

              const SizedBox(height: 18),

              Text(
                lesson.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Kanji ${lesson.startKanji} - ${lesson.endKanji}",
                style: TextStyle(
                  color: Colors.grey.shade600,
                ),
              ),

              const Spacer(),

              Row(
                children: [

                  Icon(
                    Icons.translate,
                    color: AppColors.primary,
                    size: 18,
                  ),

                  const SizedBox(width: 6),

                  Text(
                    "${lesson.kanjiCount} Kanji",
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(

                  onPressed: _isLocked
                      ? onLockedTap
                      : onTap,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isLocked
                        ? Colors.amber
                        : AppColors.primary,

                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  icon: Icon(
                    _isLocked
                        ? Icons.workspace_premium
                        : Icons.play_arrow,
                  ),

                  label: Text(
                    _isLocked
                        ? "Premium"
                        : "Open Lesson",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}