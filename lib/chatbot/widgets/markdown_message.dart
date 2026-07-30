import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class MarkdownMessage extends StatelessWidget {
  final String text;

  const MarkdownMessage({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return MarkdownBody(
      data: text,

      selectable: true,

      shrinkWrap: true,

      softLineBreak: true,

      styleSheet: MarkdownStyleSheet(
        p: const TextStyle(
          fontSize: 15,
          height: 1.6,
        ),

        h1: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),

        h2: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
        ),

        h3: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),

        h4: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),

        strong: const TextStyle(
          fontWeight: FontWeight.bold,
        ),

        em: const TextStyle(
          fontStyle: FontStyle.italic,
        ),

        blockquote: TextStyle(
          color: Colors.grey.shade700,
          fontStyle: FontStyle.italic,
        ),

        code: TextStyle(
          fontFamily: 'monospace',
          backgroundColor:
          Colors.grey.shade200,
          fontSize: 14,
        ),

        codeblockDecoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius:
          BorderRadius.circular(8),
        ),

        listBullet: const TextStyle(
          fontSize: 16,
        ),

        tableHead: const TextStyle(
          fontWeight: FontWeight.bold,
        ),

        tableBody: const TextStyle(
          fontSize: 14,
        ),

        horizontalRuleDecoration:
        const BoxDecoration(
          border: Border(
            top: BorderSide(
              width: 1,
              color: Colors.grey,
            ),
          ),
        ),
      ),

      onTapLink: (
          text,
          href,
          title,
          ) {
        // Later we'll use url_launcher
      },
    );
  }
}