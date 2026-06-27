import 'package:japanise_language/data/model/verb/verb_group_model.dart';
import 'package:japanise_language/data/services/asset_service.dart';

class VerbRepository {
  final AssetService assetService;

  VerbRepository(this.assetService);

  Future<VerbGroupModel> getGroup({
    required String level,
    required String fileName,
  }) async {
    final json =
    await assetService.loadJson(
      'assets/json/$level/verbs/$fileName',
    );

    return VerbGroupModel.fromJson(json);
  }
}