import 'package:asset/src/core/model/asset_movement_model.dart';
import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/provider/api_provider.dart';

class MovementProvider {
  final ApiProvider _apiProvider = ApiProvider();

  Future<List<AssetMovementModel>> getMovementByStatus(
    MovementStatus status,
  ) async {
    final response = await _apiProvider.get(
      'movements',
      queryParameters: {'status': status.name},
    );
    return (response.data as List<dynamic>)
        .map((e) => AssetMovementModel.fromJson(e))
        .toList();
  }
}
