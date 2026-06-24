import 'package:japanise_language/data/model/letter/kana_group_model.dart';
import 'package:japanise_language/data/services/asset_service.dart';

class KanaRepository {
  KanaRepository(this._assetService);

  final AssetService _assetService;

  Future<KanaGroupModel> getKanaGroup({
    required String alphabet,
    required String fileName,
  }) async {
    final json = await _assetService.loadJson(
      'assets/json/$alphabet/$fileName',
    );

    return KanaGroupModel.fromJson(json);
  }

  Future<List<KanaGroupModel>> getAllKanaGroups({
    required String alphabet,
  }) async {
    final basic = await getKanaGroup(
      alphabet: alphabet,
      fileName: 'basic.json',
    );

    final dakuten = await getKanaGroup(
      alphabet: alphabet,
      fileName: 'dakuten.json',
    );

    final handakuten = await getKanaGroup(
      alphabet: alphabet,
      fileName: 'handakuten.json',
    );

    return [
      basic,
      dakuten,
      handakuten,
    ];
  }
}