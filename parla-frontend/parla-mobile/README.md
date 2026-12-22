# Parla mobile (Flutter) - onboarding

Overlay files for a fresh Flutter project named `parla`. See the setup steps in the chat.

## Structure
- `lib/core/` theme tokens (colours, spacing, text), shared widgets (logo, button, selection card, onboarding scaffold)
- `lib/features/onboarding/` models, controller, local storage, the four onboarding screens
- `lib/features/auth/` `AuthRepository` interface + a fake implementation (swap for the FastAPI one later)
- `lib/features/home/` temporary landing screen with a dev "restart onboarding" button
- `assets/icon/` launcher icon sources, `assets/images/` in-app icon, `assets/icons/` Apple/Google SVGs
