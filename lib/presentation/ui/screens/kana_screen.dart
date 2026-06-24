import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/letter/kana_group_model.dart';
import 'package:japanise_language/data/model/letter/kana_letter_model.dart';
import 'package:japanise_language/presentation/state_holders/kana_controller.dart';
import 'package:japanise_language/presentation/ui/widgets/kana_detail_dialog.dart';

class KanaScreen extends StatefulWidget {
  const KanaScreen({super.key, required this.alphabet});

  final String alphabet;

  @override
  State<KanaScreen> createState() => _KanaScreenState();
}

class _KanaScreenState extends State<KanaScreen> {
  final KanaController controller = Get.find<KanaController>();

  @override
  void initState() {
    super.initState();

    controller.loadKana(alphabet: widget.alphabet);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.alphabet.capitalizeFirst ?? '')),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.groups.length,
          itemBuilder: (context, index) {
            final group = controller.groups[index];

            return _KanaGroupSection(group: group);
          },
        );
      }),
    );
  }
}

class _KanaGroupSection extends StatelessWidget {
  const _KanaGroupSection({required this.group});

  final KanaGroupModel group;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          group.title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),

          itemCount: group.letters.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: .65,
          ),

          itemBuilder: (_, index) {
            return _KanaCard(letter: group.letters[index]);
          },
        ),

        const SizedBox(height: 24),
      ],
    );
  }
}

class _KanaCard extends StatelessWidget {
  const _KanaCard({required this.letter});

  final KanaLetterModel letter;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),

      onTap: () {
        showDialog(
          context: context,
          builder: (_) {
            return KanaDetailDialog(
              letter: letter,
              alphabet: Get.find<KanaController>()
                  .selectedAlphabet
                  .value,
            );
          },
        );
      },

      child: Container(
        padding: const EdgeInsets.all(8),

        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),

          borderRadius: BorderRadius.circular(12),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              letter.character,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            Text(letter.romaji, style: const TextStyle(fontSize: 14)),

            const SizedBox(height: 4),

            Text(
              letter.bangla,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
