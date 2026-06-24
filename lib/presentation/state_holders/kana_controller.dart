import 'package:get/get.dart';
import 'package:japanise_language/data/model/letter/kana_group_model.dart';
import 'package:japanise_language/data/utils/kana_repository.dart';

class KanaController extends GetxController {
  KanaController(this._repository);

  final KanaRepository _repository;

  final RxBool isLoading = false.obs;

  final RxString selectedAlphabet = ''.obs;

  final RxList<KanaGroupModel> groups = <KanaGroupModel>[].obs;

  Future<void> loadKana({required String alphabet}) async {
    try {
      isLoading.value = true;

      selectedAlphabet.value = alphabet;

      final data = await _repository.getAllKanaGroups(alphabet: alphabet);

      groups.assignAll(data);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void clearData() {
    groups.clear();
  }

  KanaGroupModel? get basicGroup {
    try {
      return groups.firstWhere((e) => e.type == 'basic');
    } catch (_) {
      return null;
    }
  }

  KanaGroupModel? get dakutenGroup {
    try {
      return groups.firstWhere((e) => e.type == 'dakuten');
    } catch (_) {
      return null;
    }
  }

  KanaGroupModel? get handakutenGroup {
    try {
      return groups.firstWhere((e) => e.type == 'handakuten');
    } catch (_) {
      return null;
    }
  }
}
