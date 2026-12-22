import 'package:flutter/foundation.dart';

import 'models/daily_goal.dart';
import 'models/motivation.dart';

/// Number of steps shown in the onboarding progress bar.
/// Purpose -> Daily goal -> Sign up. Raise this to 4 when the placement step is added.
const int kOnboardingSteps = 3;

/// Holds the answers collected during onboarding until the account is created.
class OnboardingController extends ChangeNotifier {
  final Set<Motivation> _motivations = <Motivation>{};
  DailyGoal _dailyGoal = DailyGoal.steady; // the design pre-selects 10 min

  Set<Motivation> get motivations => Set<Motivation>.unmodifiable(_motivations);
  DailyGoal get dailyGoal => _dailyGoal;

  bool isSelected(Motivation motivation) => _motivations.contains(motivation);

  /// The purpose step needs at least one choice before the user can continue.
  bool get canContinueFromPurpose => _motivations.isNotEmpty;

  void toggleMotivation(Motivation motivation) {
    if (!_motivations.remove(motivation)) {
      _motivations.add(motivation);
    }
    notifyListeners();
  }

  void selectDailyGoal(DailyGoal goal) {
    if (_dailyGoal == goal) return;
    _dailyGoal = goal;
    notifyListeners();
  }

  /// Restores answers saved on this device (used by the dev "reset" screen and later by the API).
  void restore({
    required Iterable<Motivation> motivations,
    required DailyGoal dailyGoal,
  }) {
    _motivations
      ..clear()
      ..addAll(motivations);
    _dailyGoal = dailyGoal;
    notifyListeners();
  }

  void reset() {
    _motivations.clear();
    _dailyGoal = DailyGoal.steady;
    notifyListeners();
  }

  /// Payload shape that the FastAPI sign-up endpoint will receive.
  Map<String, dynamic> toJson() => <String, dynamic>{
        'motivations': [
          for (final m in Motivation.values)
            if (_motivations.contains(m)) m.code,
        ],
        'daily_goal_minutes': _dailyGoal.minutes,
      };
}
