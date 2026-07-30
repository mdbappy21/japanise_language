import 'package:flutter/material.dart';

class EmptyChat extends StatelessWidget {
  const EmptyChat({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircleAvatar(
              radius: 40,
              backgroundColor:
              Theme.of(context).colorScheme.primary,
              child: const Icon(
                Icons.smart_toy_rounded,
                color: Colors.white,
                size: 42,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Japanese AI Teacher",
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall,
            ),

            const SizedBox(height: 8),

            Text(
              "বাংলায় জাপানি শিখুন",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium,
            ),

            const SizedBox(height: 24),

            const Text(
              "আমি আপনাকে সাহায্য করতে পারি:",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            const Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [

                Chip(
                  avatar: Icon(Icons.book),
                  label: Text("Grammar"),
                ),

                Chip(
                  avatar: Icon(Icons.translate),
                  label: Text("Vocabulary"),
                ),

                Chip(
                  avatar: Icon(Icons.edit),
                  label: Text("Kanji"),
                ),

                Chip(
                  avatar: Icon(Icons.record_voice_over),
                  label: Text("Listening"),
                ),

                Chip(
                  avatar: Icon(Icons.menu_book),
                  label: Text("Reading"),
                ),

                Chip(
                  avatar: Icon(Icons.language),
                  label: Text("Translation"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}