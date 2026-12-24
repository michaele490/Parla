import 'package:flutter_test/flutter_test.dart';
import 'package:parla/features/onboarding/models/daily_goal.dart';
import 'package:parla/features/onboarding/models/motivation.dart';
import 'package:parla/features/onboarding/onboarding_controller.dart';

void main() {
  group('OnboardingController', () {
    test('starts with no motivations and the 10-minute goal', () {
      final c = OnboardingController();
      expect(c.motivations, isEmpty);
      expect(c.canContinueFromPurpose, isFalse);
      expect(c.dailyGoal, DailyGoal.steady);
    });

    test('toggling a motivation adds then removes it', () {
      final c = OnboardingController();
      c.toggleMotivation(Motivation.travel);
      expect(c.isSelected(Motivation.travel), isTrue);
      expect(c.canContinueFromPurpose, isTrue);
      c.toggleMotivation(Motivation.travel);
      expect(c.isSelected(Motivation.travel), isFalse);
      expect(c.canContinueFromPurpose, isFalse);
    });

    test('allows several motivations at once', () {
      final c = OnboardingController()
        ..toggleMotivation(Motivation.travel)
        ..toggleMotivation(Motivation.fun);
      expect(c.motivations, {Motivation.travel, Motivation.fun});
    });

    test('toJson uses stable codes in enum order', () {
      final c = OnboardingController()
        ..toggleMotivation(Motivation.fun)
        ..toggleMotivation(Motivation.relocation)
        ..selectDailyGoal(DailyGoal.intense);
      expect(c.toJson(), {
        'motivations': ['relocation', 'fun'],
        'daily_goal_minutes': 20,
      });
    });

    test('reset clears the answers', () {
      final c = OnboardingController()
        ..toggleMotivation(Motivation.school)
        ..selectDailyGoal(DailyGoal.casual)
        ..reset();
      expect(c.motivations, isEmpty);
      expect(c.dailyGoal, DailyGoal.steady);
    });
  });
}
