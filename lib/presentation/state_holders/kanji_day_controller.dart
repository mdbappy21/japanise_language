import 'package:get/get.dart';
import 'package:japanise_language/data/model/kanji/kanji_week_model.dart';
import 'package:japanise_language/data/utils/kanji_repository.dart';

class KanjiDayController extends GetxController {
  KanjiDayController(this._repository);

  final KanjiRepository _repository;

  bool _loading=false;

  bool get loading=>_loading;

  KanjiWeekModel? _week;

  KanjiWeekModel? get week=>_week;

  Future<void> loadWeek({
    required String level,
    required String weekFolder,
  }) async{

    _loading=true;

    update();

    _week=await _repository.getWeek(
      level: level,
      weekFolder: weekFolder,
    );

    _loading=false;

    update();

  }

}