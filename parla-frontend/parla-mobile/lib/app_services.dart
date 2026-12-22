import 'package:flutter/widgets.dart';

import 'features/auth/auth_repository.dart';
import 'features/onboarding/onboarding_controller.dart';
import 'features/onboarding/onboarding_storage.dart';

/// Lightweight dependency holder placed above MaterialApp so every screen can reach
/// the shared services with `AppServices.of(context)`.
class AppServices extends InheritedWidget {
  const AppServices({
    super.key,
    required this.onboarding,
    required this.auth,
    required this.storage,
    required super.child,
  });

  final OnboardingController onboarding;
  final AuthRepository auth;
  final OnboardingStorage storage;

  static AppServices of(BuildContext context) {
    final services = context.getInheritedWidgetOfExactType<AppServices>();
    assert(services != null, 'No AppServices found above this context.');
    return services!;
  }

  @override
  bool updateShouldNotify(AppServices oldWidget) => false;
}
