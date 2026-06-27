import 'package:flutter/material.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_word_model.dart';

class VocabularyTable extends StatelessWidget {
  final List<VocabularyWordModel> words;

  const VocabularyTable({
    super.key,
    required this.words,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,

      child: DataTable(
        headingRowColor: WidgetStateProperty.all(
          Colors.grey.shade400,
        ),
        dataRowColor: WidgetStateProperty.all(
          Colors.grey.shade200,
        ),
        columns: const [
          DataColumn(
            label: Text("জাপানি (কানা)"),
          ),
          DataColumn(
            label: Text("রোমাজি"),
          ),
          DataColumn(
            label: Text("বাংলা অর্থ"),
          ),
        ],

        rows: words.map((word) {
          return DataRow(
            cells: [
              DataCell(Text(word.jp)),
              DataCell(Text(word.romaji)),
              DataCell(Text(word.bangla)),
            ],
          );
        }).toList(),
      ),
    );
  }
}