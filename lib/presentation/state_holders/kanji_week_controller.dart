import 'package:get/get.dart';
import 'package:japanise_language/data/model/kanji/kanji_weeks_model.dart';
import 'package:japanise_language/data/utils/kanji_repository.dart';

class KanjiWeekController extends GetxController {
  KanjiWeekController(this._repository);

  final KanjiRepository _repository;

  bool _loading =false;

  bool get loading=>_loading;

  KanjiWeeksModel? _weeks;

  KanjiWeeksModel? get weeks=>_weeks;

  Future<void> loadWeeks(String level) async{

    _loading=true;

    update();

    _weeks=await _repository.getWeeks(level: level);

    _loading=false;

    update();

  }

}