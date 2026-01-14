class UserSettings {
  bool isVibrationEnabled;
  bool isDarkMode;
  double defaultVolume;

  UserSettings({
    this.isVibrationEnabled = true,
    this.isDarkMode = false,
    this.defaultVolume = 0.8,
  });
}