import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app_services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/onboarding_scaffold.dart';
import '../../../core/widgets/parla_button.dart';
import '../../auth/auth_repository.dart';
import '../../home/home_placeholder_screen.dart';
import '../onboarding_controller.dart';

/// Step 3: create an account to save progress.
///
/// NOTE: sign-in providers are not wired up yet. Every button calls the
/// [AuthRepository], which is currently a fake that always succeeds.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  AuthProvider? _busyProvider;

  bool get _isBusy => _busyProvider != null;

  Future<void> _signUp(AuthProvider provider) async {
    final services = AppServices.of(context);
    setState(() => _busyProvider = provider);
    try {
      await services.auth.signUp(
        provider,
        onboardingAnswers: services.onboarding.toJson(),
      );
      await services.storage.saveCompleted(services.onboarding);
      _goHome();
    } catch (_) {
      _showError();
    }
  }

  Future<void> _logIn() async {
    final services = AppServices.of(context);
    setState(() => _busyProvider = AuthProvider.email);
    try {
      await services.auth.signIn(AuthProvider.email);
      await services.storage.markCompleted();
      _goHome();
    } catch (_) {
      _showError();
    }
  }

  void _goHome() {
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const HomePlaceholderScreen()),
      (route) => false,
    );
  }

  void _showError() {
    if (!mounted) return;
    setState(() => _busyProvider = null);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Something went wrong. Please try again.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      step: 3,
      totalSteps: kOnboardingSteps,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 64,
              height: 64,
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.outlineVariant),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                'assets/images/parla_icon.png',
                fit: BoxFit.cover,
                semanticLabel: 'Parla logo',
              ),
            ),
          ),
          const OnboardingTitleBlock(
            centered: true,
            title: 'Save your progress',
            subtitle:
                'Create your Parla profile to track your progress and compete with friends',
          ),
          const SizedBox(height: AppSpacing.xl),
          ParlaButton(
            label: 'Continue with Apple',
            variant: ParlaButtonVariant.dark,
            leading: SvgPicture.asset('assets/icons/apple.svg', width: 20, height: 20),
            isLoading: _busyProvider == AuthProvider.apple,
            onPressed: _isBusy ? null : () => _signUp(AuthProvider.apple),
          ),
          const SizedBox(height: AppSpacing.md),
          ParlaButton(
            label: 'Continue with Google',
            variant: ParlaButtonVariant.outlined,
            leading: SvgPicture.asset('assets/icons/google.svg', width: 20, height: 20),
            isLoading: _busyProvider == AuthProvider.google,
            onPressed: _isBusy ? null : () => _signUp(AuthProvider.google),
          ),
          const SizedBox(height: AppSpacing.md),
          ParlaButton(
            label: 'Sign up with Email',
            leading: const Icon(Icons.mail_outline, size: 20),
            isLoading: _busyProvider == AuthProvider.email,
            onPressed: _isBusy ? null : () => _signUp(AuthProvider.email),
          ),
        ],
      ),
      footer: TextButton(
        onPressed: _isBusy ? null : _logIn,
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          textStyle: AppText.labelLg,
        ),
        child: const Text('Already have an account? Log in'),
      ),
    );
  }
}
