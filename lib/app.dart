import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/foxir/metadata.dart';
import 'components/paximus/metadata.dart';
import 'l10n/better_today/better_today_languages.dart';
import 'pages/bettertoday.dart';
import 'pages/contact.dart';
import 'pages/home.dart';
import 'pages/legal/legal_pages.dart';
import 'pages/not_found.dart';
import 'pages/paximus.dart';

/// The root component: the Foxir Apps umbrella site with one route per app.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Router(
      routes: [
        Route(
          path: '/',
          title: foxirHomeTitle,
          builder: (context, state) => const HomePage(),
        ),
        Route(
          path: '/contact',
          title: foxirContactTitle,
          builder: (context, state) => const ContactPage(),
        ),
        Route(
          path: '/paximus',
          title: paximusPageTitle,
          builder: (context, state) => const PaximusPage(),
        ),
        Route(
          path: '/paximus/privacy-policy',
          title: 'Privacy Policy — Paximus',
          builder: (context, state) => const PaximusPrivacyPage(),
        ),
        Route(
          path: '/paximus/terms-of-service',
          title: 'Terms of Service — Paximus',
          builder: (context, state) => const PaximusTermsPage(),
        ),
        for (final copy in betterTodayLanguages)
          Route(
            path: copy.path,
            title: copy.pageTitle,
            builder: (context, state) => BetterTodayPage(copy: copy),
          ),
        Route(
          path: '/bettertoday/privacy-policy',
          title: 'Privacy Policy — Better Today',
          builder: (context, state) => const BetterTodayPrivacyPage(),
        ),
        Route(
          path: '/bettertoday/terms-of-service',
          title: 'Terms of Service — Better Today',
          builder: (context, state) => const BetterTodayTermsPage(),
        ),
        // The Vercel build moves this page to `404.html`, which is what visitors
        // of an unknown address get.
        Route(
          path: '/404',
          title: notFoundTitle,
          builder: (context, state) => const NotFoundPage(),
        ),
      ],
      errorBuilder: (context, state) => const NotFoundPage(),
    );
  }
}
