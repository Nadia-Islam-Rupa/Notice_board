/// Application-wide constants for Notice 101.
class AppConstants {
  const AppConstants._();

  static const Duration verificationApiDelay = Duration(seconds: 5);
  static const Duration demoApiDelay = Duration(milliseconds: 500);
  static const Duration mockWriteDelay = Duration(milliseconds: 120);
  static const Duration snackbarDuration = Duration(seconds: 4);
  static const String readStateStorageKey = 'notice_read_states_v1';
  static const String themeModeStorageKey = 'theme_mode_v1';
}
