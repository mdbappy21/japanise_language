import 'package:flutter/material.dart';
import 'package:japanise_language/data/model/kanji/example_model.dart';
import 'package:japanise_language/data/model/kanji/kanji_model.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_model.dart';
import 'package:japanise_language/presentation/ui/utils/app_colors.dart';

class KanjiExpansionTile extends StatelessWidget {
  const KanjiExpansionTile({
    super.key,
    required this.kanji,
    required this.onPlay,
    required this.onPractice,
  });

  final KanjiModel kanji;
  final VoidCallback onPlay;
  final VoidCallback onPractice;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),

          leading: CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary.withAlpha(32),
            child: Text(
              kanji.kanji,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),

          title: Text(
            kanji.kanji,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),

          subtitle: Text(kanji.meaning),

          childrenPadding: const EdgeInsets.fromLTRB(
            18,
            0,
            18,
            18,
          ),

          children: [

            Center(
              child: Text(
                kanji.kanji,
                style: const TextStyle(
                  fontSize: 90,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 24),

            _buildInfoRow(
              "Meaning",
              kanji.meaning,
            ),

            _buildInfoRow(
              "English",
              kanji.meaningEn,
            ),

            _buildInfoRow(
              "Kunyomi",
              kanji.kunyomi,
            ),

            _buildInfoRow(
              "Onyomi",
              kanji.onyomi,
            ),

            if (kanji.mnemonic.isNotEmpty) ...[
              const SizedBox(height: 24),

              _buildSectionTitle("Mnemonic"),

              Text(
                kanji.mnemonic,
                style: const TextStyle(height: 1.6),
              ),
            ],

            if (kanji.note.isNotEmpty) ...[
              const SizedBox(height: 20),

              _buildSectionTitle("Note"),

              Text(
                kanji.note,
                style: const TextStyle(height: 1.6),
              ),
            ],

            if (kanji.vocabulary.isNotEmpty) ...[
              const SizedBox(height: 24),

              _buildSectionTitle("Vocabulary"),

              ...kanji.vocabulary.map(
                _buildVocabulary,
              ),
            ],

            if (kanji.examples.isNotEmpty) ...[
              const SizedBox(height: 24),

              _buildSectionTitle("Example Sentences"),

              ...kanji.examples.map(
                _buildExample,
              ),
            ],

            const SizedBox(height: 24),

            // Row(
            //   children: [
            //
            //     Expanded(
            //       child: OutlinedButton.icon(
            //         onPressed: onPlay,
            //         icon: const Icon(Icons.play_circle_outline),
            //         label: const Text("Play"),
            //       ),
            //     ),
            //
            //     const SizedBox(width: 12),
            //
            //     Expanded(
            //       child: ElevatedButton.icon(
            //         onPressed: onPractice,
            //         style: ElevatedButton.styleFrom(
            //           backgroundColor: AppColors.primary,
            //           foregroundColor: Colors.white,
            //         ),
            //         icon: const Icon(Icons.edit),
            //         label: const Text("Practice"),
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 17,
        ),
      ),
    );
  }

  Widget _buildInfoRow(
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          SizedBox(
            width: 90,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabulary(
      VocabularyModel item,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: Colors.grey.shade100,
      child: ListTile(
        dense: true,

        title: Text(
          item.word,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          item.reading,
        ),

        trailing: Text(item.meaning),
      ),
    );
  }

  Widget _buildExample(
      ExampleModel item,
      ) {
    return Container(
      width: double.infinity,

      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.grey.shade50,

        borderRadius: BorderRadius.circular(10),

        border: const Border(
          left: BorderSide(
            color: AppColors.primary,
            width: 4,
          ),
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            item.jp,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            item.reading,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),

          const Divider(),

          Text(item.bn),
        ],
      ),
    );
  }
}