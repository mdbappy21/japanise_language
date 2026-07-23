import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/mock_exam_controller.dart';

class ResultSummaryCard extends GetView<MockExamController> {
  const ResultSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final passed = controller.isPassed;

    final percentage = (controller.totalScore / controller.lesson.totalMarks) * 100;
      return Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [

              CircleAvatar(
                radius: 42,
                backgroundColor:
                passed ? Colors.green.shade100 : Colors.red.shade100,
                child: Icon(
                  passed ? Icons.check_circle : Icons.cancel,
                  size: 55,
                  color: passed ? Colors.green : Colors.red,
                ),
              ),

              const SizedBox(height: 18),

              Text(
                passed ? "PASS" : "FAIL",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: passed ? Colors.green : Colors.red,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                passed
                    ? "Congratulations!"
                    : "Better luck next time.",
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 24),

              Row(
                children: [

                  Expanded(
                    child: _StatItem(
                      title: "Score",
                      value:
                      "${controller.totalScore}/${controller.lesson.totalMarks}",
                    ),
                  ),

                  Expanded(
                    child: _StatItem(
                      title: "Pass Mark",
                      value:
                      "${controller.lesson.overallPassMark}",
                    ),
                  ),

                  Expanded(
                    child: _StatItem(
                      title: "Percentage",
                      value:
                      "${percentage.toStringAsFixed(1)}%",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}