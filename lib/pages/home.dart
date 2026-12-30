import 'package:jaspr/jaspr.dart';

import '../components/foxir/foxir_apps.dart';
import '../components/foxir/foxir_hero.dart';
import '../components/foxir/foxir_screen.dart';
import '../components/foxir/metadata.dart';

/// Foxir Apps home page, served at `/`: the headline and the apps.
class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    return const FoxirScreen(
      metadata: FoxirMetadata.home(),
      children: [
        FoxirHero(accent: 'Quiet apps', rest: 'for loud days.'),
        FoxirApps(),
      ],
    );
  }
}
