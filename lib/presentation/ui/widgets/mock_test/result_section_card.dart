import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/mock_exam_controller.dart';

class ResultSectionCard extends GetView<MockExamController> {
  const ResultSectionCard({super.key, required this.sectionIndex});

  final int sectionIndex;

  @override
  Widget build(BuildContext context) {
    final section = controller.lesson.sections[sectionIndex];

    final score = controller.sectionScore(sectionIndex);

    final correct = controller.sectionCorrectCount(sectionIndex);

    final totalMarks = section.questionCount * section.markPerQuestion;

    final passed = controller.sectionPassed(sectionIndex);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  passed ? Icons.check_circle : Icons.cancel,
                  color: passed ? Colors.green : Colors.red,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    section.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: passed ? Colors.green.shade100 : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    passed ? "PASS" : "FAIL",
                    style: TextStyle(
                      color: passed
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            _row("Correct", "$correct / ${section.questionCount}"),

            _row("Marks", "$score / $totalMarks"),

            _row("Pass Mark", "${section.passMark}"),

            _row("Time", "${section.timeLimit ~/ 60} Minutes"),
          ],
        ),
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontSize: 15))),

          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
