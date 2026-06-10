import 'package:get/get.dart';
import 'package:japanise_language/data/model/level_model.dart';
import 'package:japanise_language/data/services/json_service.dart';

class HomeController extends GetxController {
  bool _loading = true;

  bool get loading => _loading;

  final List<LevelModel> levels = [];

  Future<void> loadData() async {
    _loading = true;
    update();

    levels.clear();

    levels.add(await JsonService.loadLevel('alphabet'),);

    levels.add(await JsonService.loadLevel('n5'));

    levels.add(await JsonService.loadLevel('n4'));

    levels.add(await JsonService.loadLevel('n3'));

    levels.add(await JsonService.loadLevel('n2'));

    levels.add(await JsonService.loadLevel('n1'));

    _loading = false;
    update();
  }

  @override
  void onInit() {
    loadData();
    super.onInit();
  }
}
