import 'package:shared_preferences/shared_preferences.dart';

import 'models/daily_goal.dart';
import 'models/motivation.dart';
import 'onboarding_controller.dart';

/// Remembers on this device whether onboarding is finished.
/// Temporary stand-in: once the backend exists, answers live in the user's profile.
class OnboardingStorage {
  OnboardingStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _completedKey = 'onboarding_completed';
  static const _motivationsKey = 'onboarding_motivations';
  static const _goalKey = 'onboarding_daily_goal_minutes';

  bool get isCompleted => _prefs.getBool(_completedKey) ?? false;

  List<Motivation> get savedMotivations => [
        for (final code in _prefs.getStringList(_motivationsKey) ?? <String>[])
          if (Motivation.fromCode(code) != null) Motivation.fromCode(code)!,
      ];

  DailyGoal? get savedDailyGoal {
    final minutes = _prefs.getInt(_goalKey);
    return minutes == null ? null : DailyGoal.fromMinutes(minutes);
  }

  Future<void> saveCompleted(OnboardingController answers) async {
    await _prefs.setStringList(
      _motivationsKey,
      [for (final m in answers.motivations) m.code],
    );
    await _prefs.setInt(_goalKey, answers.dailyGoal.minutes);
    await _prefs.setBool(_completedKey, true);
  }

  /// For returning users who log in instead of onboarding again.
  Future<void> markCompleted() => _prefs.setBool(_completedKey, true);

  Future<void> clear() async {
    await _prefs.remove(_completedKey);
    await _prefs.remove(_motivationsKey);
    await _prefs.remove(_goalKey);
  }
}
