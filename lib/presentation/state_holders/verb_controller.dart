import 'package:get/get.dart';
import 'package:japanise_language/data/model/verb/verb_model.dart';
import 'package:japanise_language/data/utils/verb_repository.dart';

class VerbController extends GetxController {
  final VerbRepository repository;

  VerbController(this.repository);

  final RxBool isLoading = false.obs;
  final RxInt selectedTab = 0.obs;

  final RxList<VerbModel> group1 = <VerbModel>[].obs;
  final RxList<VerbModel> group2 = <VerbModel>[].obs;
  final RxList<VerbModel> group3 = <VerbModel>[].obs;

  /// Currently expanded tile
  final RxString expandedKey = ''.obs;

  List<VerbGroupSection> get filteredSections {
    switch (selectedTab.value) {
      case 1:
        return [VerbGroupSection(title: 'Group I', index: 1, verbs: group1)];

      case 2:
        return [VerbGroupSection(title: 'Group II', index: 2, verbs: group2)];

      case 3:
        return [VerbGroupSection(title: 'Group III', index: 3, verbs: group3)];

      default:
        return [
          VerbGroupSection(title: 'Group I', index: 1, verbs: group1),
          VerbGroupSection(title: 'Group II', index: 2, verbs: group2),
          VerbGroupSection(title: 'Group III', index: 3, verbs: group3),
        ];
    }
  }

  List<VerbModel> get filteredVerbs {
    switch (selectedTab.value) {
      case 1:
        return group1;

      case 2:
        return group2;

      case 3:
        return group3;

      default:
        return [...group1, ...group2, ...group3];
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadAllVerbs();
  }

  Future<void> loadAllVerbs() async {
    try {
      isLoading.value = true;

      final g1 = await repository.getGroup(
        level: 'n5',
        fileName: 'group_1.json',
      );

      final g2 = await repository.getGroup(
        level: 'n5',
        fileName: 'group_2.json',
      );

      final g3 = await repository.getGroup(
        level: 'n5',
        fileName: 'group_3.json',
      );

      group1.assignAll(g1.verbs);
      group2.assignAll(g2.verbs);
      group3.assignAll(g3.verbs);
    } finally {
      isLoading.value = false;
    }
  }

  void changeTab(int index) {
    selectedTab.value = index;

    // Close any expanded tile when changing tabs
    expandedKey.value = '';
  }

  /// Ensures only one tile can stay expanded
  void toggleExpansion(String key) {
    if (expandedKey.value == key) {
      expandedKey.value = '';
    } else {
      expandedKey.value = key;
    }
  }

  bool isExpanded(String key) {
    return expandedKey.value == key;
  }
}

class VerbGroupSection {
  final String title;
  final int index;
  final List<VerbModel> verbs;

  const VerbGroupSection({
    required this.title,
    required this.index,
    required this.verbs,
  });
}
