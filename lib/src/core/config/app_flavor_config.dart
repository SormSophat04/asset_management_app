class AppFlavorConfig {
  final FlavorData flavorData;
  const AppFlavorConfig({required this.flavorData});

  // Production config (default)
  static final production = AppFlavorConfig(flavorData: FlavorData.production);

  // UAT config
  static final uat = AppFlavorConfig(flavorData: FlavorData.uat);

  // Current flavor (default to production)
  static AppFlavorConfig? _current;

  // Set flavor (for UAT)
  static void setFlavor(AppFlavorConfig? config) => _current = config;

  // Getter for flavor
  static FlavorData get flavor => (_current ?? production).flavorData;
}

class FlavorData {
  final String baseUrl;
  const FlavorData({required this.baseUrl});

  static final uat = FlavorData(baseUrl: 'uat');

  static final production = FlavorData(baseUrl: 'prod');
}
