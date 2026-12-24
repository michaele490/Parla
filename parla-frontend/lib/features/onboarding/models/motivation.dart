import 'package:material_ui/material_ui.dart';

/// Why the learner is studying Italian. Multiple can be chosen.
/// [code] is the stable value that will be sent to the backend.
enum Motivation {
  relocation('relocation', 'Relocation', Icons.flight_land),
  travel('travel', 'Travel', Icons.luggage),
  familyHeritage('family_heritage', 'Family / Heritage', Icons.family_restroom),
  school('school', 'School', Icons.school),
  challenge('challenge', 'Seeking Challenge', Icons.psychology),
  fun('fun', 'Just for Fun', Icons.sentiment_satisfied);

  const Motivation(this.code, this.label, this.icon);

  final String code;
  final String label;
  final IconData icon;

  static Motivation? fromCode(String code) {
    for (final m in Motivation.values) {
      if (m.code == code) return m;
    }
    return null;
  }
}
