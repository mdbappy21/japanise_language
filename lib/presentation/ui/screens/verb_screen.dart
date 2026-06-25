import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/verb_controller.dart';
import 'package:japanise_language/presentation/ui/utils/app_colors.dart';

class VerbScreen extends GetView<VerbController> {
  const VerbScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verb Conjugation')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'আপডেটেড ভার্ব কনজুগেশন',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'কালার কোড: Group I (নীল), Group II (সবুজ), Group III (কমলা)',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),

            _buildTabs(),

            Expanded(
              child: ListView.builder(
                itemCount: controller.filteredVerbs.length,
                itemBuilder: (_, index) {
                  final verb = controller.filteredVerbs[index];

                  return _VerbTile(
                    index: index,
                    verb: verb,
                    groupColor: _getGroupColor(verb),
                    groupText: _getGroupText(verb),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildTabs() {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            _tab('সব', 0),
            _tab('Group I', 1),
            _tab('Group II', 2),
            _tab('Group III', 3),
          ],
        ),
      );
    });
  }

  Widget _tab(String title, int index) {
    final selected = controller.selectedTab.value == index;

    Color color;

    switch (index) {
      case 1:
        color = AppColors.group1;
        break;
      case 2:
        color = AppColors.group2;
        break;
      case 3:
        color = AppColors.group3;
        break;
      default:
        color = AppColors.textPrimary;
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () => controller.changeTab(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? color : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : color,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getGroupColor(dynamic verb) {
    if (controller.group1.contains(verb)) {
      return AppColors.group1;
    }

    if (controller.group2.contains(verb)) {
      return AppColors.group2;
    }

    return AppColors.group3;
  }

  String _getGroupText(dynamic verb) {
    if (controller.group1.contains(verb)) {
      return 'Group I';
    }

    if (controller.group2.contains(verb)) {
      return 'Group II';
    }

    return 'Group III';
  }
}

class _VerbTile extends StatefulWidget {
  const _VerbTile({
    required this.index,
    required this.verb,
    required this.groupColor,
    required this.groupText,
  });

  final int index;
  final dynamic verb;
  final Color groupColor;
  final String groupText;

  @override
  State<_VerbTile> createState() => _VerbTileState();
}

class _VerbTileState extends State<_VerbTile> {
  final controller = Get.find<VerbController>();

  @override
  Widget build(BuildContext context) {
    final tileKey =
        '${controller.selectedTab.value}_${widget.index}';

    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(32),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: ExpansionTile(
            key: ValueKey(
              '$tileKey-${controller.expandedKey.value}',
            ),

            initiallyExpanded:
            controller.expandedKey.value ==
                tileKey,

            onExpansionChanged: (expanded) {
              if (expanded) {
                controller.expandedKey.value =
                    tileKey;
              } else if (controller
                  .expandedKey.value ==
                  tileKey) {
                controller.expandedKey.value =
                '';
              }
            },

            tilePadding:
            const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),

            shape:
            const RoundedRectangleBorder(),

            collapsedShape:
            const RoundedRectangleBorder(),

            leading: Container(
              width: 5,
              height: 50,
              decoration: BoxDecoration(
                color: widget.groupColor,
                borderRadius:
                BorderRadius.circular(20),
              ),
            ),

            title: Text(
              widget.verb.japanese,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),

            subtitle: Padding(
              padding:
              const EdgeInsets.only(top: 4),
              child: Text(
                '${widget.verb.bangla} (${widget.verb.english})',
                style: const TextStyle(
                  color:
                  AppColors.textSecondary,
                ),
              ),
            ),

            trailing: Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: widget.groupColor,
                borderRadius:
                BorderRadius.circular(20),
              ),
              child: Text(
                widget.groupText,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),

            children: [
              Padding(
                padding:
                const EdgeInsets.all(12),
                child: GridView.count(
                  primary: false,
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics:
                  const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.8,
                  children: [
                    _box(
                      'MASU',
                      widget.verb.masu,
                    ),
                    _box(
                      'TE',
                      widget.verb.te,
                    ),
                    _box(
                      'TA',
                      widget.verb.ta,
                    ),
                    _box(
                      'NAI',
                      widget.verb.nai,
                      color:
                      AppColors.error,
                    ),
                    _box(
                      'DICT',
                      widget.verb.dict,
                    ),
                    _box(
                      'LESSON',
                      widget.verb.lesson
                          .toString(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _box(
      String title,
      String value, {
        Color? color,
      }) {
    return Container(
      margin: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: AppColors.border,
        ),
        borderRadius:
        BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color:
              AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight:
              FontWeight.bold,
              color: color ??
                  AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
