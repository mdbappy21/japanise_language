import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/mock_exam_controller.dart';

class ReviewQuestionTile extends GetView<MockExamController> {
  const ReviewQuestionTile({
    super.key,
    required this.sectionIndex,
    required this.questionIndex,
  });

  final int sectionIndex;
  final int questionIndex;

  @override
  Widget build(BuildContext context) {
    final section = controller.lesson.sections[sectionIndex];
    final question = section.questions[questionIndex];

    final answered = controller.isAnswered(sectionIndex, questionIndex);

    final correct = controller.isCorrect(sectionIndex, questionIndex);

    final selected = controller.userAnswer(sectionIndex, questionIndex);

    Color borderColor;
    Color backgroundColor;
    IconData icon;

    if (!answered) {
      borderColor = Colors.orange;
      backgroundColor = Colors.orange.shade50;
      icon = Icons.help_outline;
    } else if (correct) {
      borderColor = Colors.green;
      backgroundColor = Colors.green.shade50;
      icon = Icons.check_circle;
    } else {
      borderColor = Colors.red;
      backgroundColor = Colors.red.shade50;
      icon = Icons.cancel;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        leading: Icon(icon, color: borderColor),
        title: Text(
          "Question ${questionIndex + 1}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(question.question),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          const Divider(),

          _InfoRow(
            title: "Your Answer",
            value: answered ? question.options[selected!] : "Not Answered",
          ),

          const SizedBox(height: 10),

          _InfoRow(
            title: "Correct Answer",
            value: question.options[question.correctAnswer],
          ),

          const SizedBox(height: 16),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Explanation",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 6),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              question.explanation,
              style: const TextStyle(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),

        Expanded(child: Text(value)),
      ],
    );
  }
}
