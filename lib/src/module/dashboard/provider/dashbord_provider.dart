import 'package:asset/src/core/model/asset_model.dart';
import 'package:asset/src/core/provider/api_provider.dart';

class DashbordProvider {
  final ApiProvider _apiProvider = ApiProvider();

  Future<List<AssetModel>> getAssets() async {
    final response = await _apiProvider.get('assets');
    return (response.data as List).map((e) => AssetModel.fromJson(e)).toList();
  }
}
