import 'package:flutter/material.dart';

class ReadingPassageCard extends StatelessWidget {
  const ReadingPassageCard({
    super.key,
    required this.passage,
  });

  final String passage;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.menu_book_rounded,
                  color: Colors.blue,
                ),
                SizedBox(width: 8),
                Text(
                  'Reading Passage',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            SelectableText(
              passage,
              style: const TextStyle(
                fontSize: 18,
                height: 1.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}