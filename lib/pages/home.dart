import 'package:jaspr/jaspr.dart';

import '../components/foxir/foxir_apps.dart';
import '../components/foxir/foxir_hero.dart';
import '../components/foxir/foxir_screen.dart';
import '../l10n/foxir/foxir_copy.dart';

/// Foxir Apps home page: the headline and the apps. Served at `/` in English
/// and at `/tr` and so on in the other languages.
class HomePage extends StatelessComponent {
  const HomePage({required this.copy, super.key});

  final FoxirCopy copy;

  @override
  Component build(BuildContext context) {
    return FoxirScreen(
      copy: copy,
      children: [
        FoxirHero(headline: copy.homeHeadline, fit: copy.homeFit),
        FoxirApps(copy: copy),
      ],
    );
  }
}
