import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_word_model.dart';

enum FlashFrontType { japanese, english, bangla }

class FlashCardWidget extends StatefulWidget {
  final List<VocabularyWordModel> words;

  const FlashCardWidget({super.key, required this.words});

  @override
  State<FlashCardWidget> createState() => _FlashCardWidgetState();
}

class _FlashCardWidgetState extends State<FlashCardWidget> {
  int currentIndex = 0;

  bool shuffleMode = false;

  FlashFrontType frontType = FlashFrontType.japanese;

  late List<VocabularyWordModel> flashWords;

  @override
  void initState() {
    super.initState();

    flashWords = List.from(widget.words);
  }

  @override
  Widget build(BuildContext context) {
    final word = flashWords[currentIndex];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.restore),
              onPressed: () {
                setState(() {
                  flashWords.shuffle();
                  currentIndex = 0;
                });
              },
            ),

            const Text(
              "শব্দার্থ ফ্ল্যাশকার্ড",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            IconButton(
              icon: const Icon(Icons.swap_horiz),
              onPressed: () {
                setState(() {
                  if (frontType == FlashFrontType.japanese) {
                    frontType = FlashFrontType.english;
                  } else if (frontType == FlashFrontType.english) {
                    frontType = FlashFrontType.bangla;
                  } else {
                    frontType = FlashFrontType.japanese;
                  }
                });
              },
            ),
          ],
        ),
        SizedBox(
          height: 300,
          child: FlipCard(
            key: ValueKey(frontType),
            front: Card(
              child: Center(
                child: Text(
                  getFrontText(word),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            back: Card(
              child: Center(
                child: getBackContent(word),
              ),
            ),
          ),
        ),

        const SizedBox(height: 24),

        Row(
          children: [
            CircleAvatar(
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new),
                onPressed: () {
                  if (currentIndex > 0) {
                    setState(() {
                      currentIndex--;
                    });
                  }
                },
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Text(
                      "CARD ${currentIndex + 1} / ${flashWords.length}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 8),

                    LinearProgressIndicator(
                      value: (currentIndex + 1) / flashWords.length,

                      minHeight: 6,

                      borderRadius: BorderRadius.circular(20),
                    ),
                  ],
                ),
              ),
            ),

            CircleAvatar(
              child: IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: () {
                  if (currentIndex < flashWords.length - 1) {
                    setState(() {
                      currentIndex++;
                    });
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  String getFrontText(VocabularyWordModel word) {
    switch (frontType) {
      case FlashFrontType.japanese:
        return word.jp;

      case FlashFrontType.english:
        return word.english;

      case FlashFrontType.bangla:
        return word.bangla;
    }
  }

  Widget getBackContent(VocabularyWordModel word) {
    switch (frontType) {
      case FlashFrontType.japanese:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              word.bangla,
              style: const TextStyle(fontSize: 28),
            ),
            const SizedBox(height: 10),
            Text(
              word.english,
              style: const TextStyle(fontSize: 22),
            ),
          ],
        );

      case FlashFrontType.bangla:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              word.jp,
              style: const TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              word.english,
              style: const TextStyle(fontSize: 22),
            ),
          ],
        );

      case FlashFrontType.english:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              word.jp,
              style: const TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              word.bangla,
              style: const TextStyle(fontSize: 28),
            ),
          ],
        );
    }
  }
}
