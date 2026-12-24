enum AuthProvider { apple, google, email }

/// Everything the UI needs from authentication.
/// Swap [FakeAuthRepository] for an HTTP implementation once the FastAPI auth endpoints exist;
/// no screen code has to change.
abstract class AuthRepository {
  Future<void> signUp(
    AuthProvider provider, {
    required Map<String, dynamic> onboardingAnswers,
  });

  Future<void> signIn(AuthProvider provider);
}

/// Placeholder that pretends to create an account. No data leaves the device.
class FakeAuthRepository implements AuthRepository {
  @override
  Future<void> signUp(
    AuthProvider provider, {
    required Map<String, dynamic> onboardingAnswers,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
  }

  @override
  Future<void> signIn(AuthProvider provider) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
  }
}
