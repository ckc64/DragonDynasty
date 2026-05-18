class AppConstants {
  AppConstants._();

  // Stats
  static const int maxStat = 100;
  static const int minStat = 0;
  static const int deathAge = 120;

  // Age per turn
  static const int minYearsPerTurn = 8;
  static const int maxYearsPerTurn = 15;

  // Life stage thresholds
  static const int hatchlingMinAge = 1;
  static const int adultMinAge = 26;
  static const int ancientMinAge = 100;

  // Era thresholds
  static const int industrialMinAge = 301;
  static const int modernMinAge = 601;

  // Base stats per dragon type
  static const Map<String, Map<String, int>> dragonBaseStats = {
    'fire': {
      'strength': 80,
      'stealth': 40,
      'wisdom': 50,
      'fear': 70,
      'hoard': 60,
    },
    'ice': {
      'strength': 50,
      'stealth': 75,
      'wisdom': 80,
      'fear': 40,
      'hoard': 55,
    },
    'shadow': {
      'strength': 60,
      'stealth': 90,
      'wisdom': 65,
      'fear': 60,
      'hoard': 45,
    },
  };

  // Asset paths
  static const String dragonsPath = 'assets/images/dragons/';
  static const String backgroundsPath = 'assets/images/backgrounds/';
  static const String uiPath = 'assets/images/ui/';
  static const String scenesPath = 'assets/images/scenes/';
}
