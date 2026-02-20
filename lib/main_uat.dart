import 'package:asset/src/core/config/app_flavor_config.dart';
import 'main.dart' as mn;

void main() {
  AppFlavorConfig.setFlavor(AppFlavorConfig.uat);
  mn.main();
}
