import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../legal/better_privacy.dart';
import '../../legal/better_terms.dart';
import '../../legal/paximus_privacy.dart';
import '../../legal/paximus_terms.dart';
import 'app_legal_page.dart';

class PaximusPrivacyPage extends StatelessComponent {
  const PaximusPrivacyPage({super.key});

  @override
  Component build(BuildContext context) {
    return const AppLegalPage(
      shell: LegalAppShell.paximus,
      document: paximusPrivacy,
      path: privacyPolicyUrl,
      description: 'What information the Paximus app and website collect, how it is used and the choices you have.',
    );
  }
}

class PaximusTermsPage extends StatelessComponent {
  const PaximusTermsPage({super.key});

  @override
  Component build(BuildContext context) {
    return const AppLegalPage(
      shell: LegalAppShell.paximus,
      document: paximusTerms,
      path: termsOfServiceUrl,
      description: 'The terms that apply when you use the Paximus app and website, made by Foxir Apps.',
    );
  }
}

class BetterTodayPrivacyPage extends StatelessComponent {
  const BetterTodayPrivacyPage({super.key});

  @override
  Component build(BuildContext context) {
    return const AppLegalPage(
      shell: LegalAppShell.betterToday,
      document: betterPrivacy,
      path: betterPrivacyUrl,
      description:
          'What information the Better Today? app and website collect, how it is used and the choices you have.',
    );
  }
}

class BetterTodayTermsPage extends StatelessComponent {
  const BetterTodayTermsPage({super.key});

  @override
  Component build(BuildContext context) {
    return const AppLegalPage(
      shell: LegalAppShell.betterToday,
      document: betterTerms,
      path: betterTermsUrl,
      description: 'The terms that apply when you use the Better Today? app and website, made by Foxir Apps.',
    );
  }
}
