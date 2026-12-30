import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import '../../components/app_favicon.dart';
import '../../components/bettertoday/footer.dart' as better;
import '../../components/bettertoday/header.dart' as better;
import '../../components/legal/legal_document_view.dart';
import '../../components/paximus/footer.dart' as paximus;
import '../../components/paximus/header.dart' as paximus;
import '../../constants/organization.dart';
import '../../constants/theme.dart';
import '../../legal/legal_document.dart';

/// Which app chrome (header/footer + page class) wraps a legal document.
enum LegalAppShell { paximus, betterToday }

/// Legal document page inside an app landing shell.
class AppLegalPage extends StatelessComponent {
  const AppLegalPage({
    required this.shell,
    required this.document,
    required this.path,
    required this.description,
    super.key,
  });

  final LegalAppShell shell;
  final LegalDocument document;

  /// Address of the page and its text in search results.
  final String path;
  final String description;

  @override
  Component build(BuildContext context) {
    final (:pageClass, :backHref, :backLabel, :favicon, :header, :footer) =
        switch (shell) {
      LegalAppShell.paximus => (
          pageClass: 'paximus',
          backHref: '/paximus',
          backLabel: 'Back to Paximus',
          favicon: paximusIconSrc,
          header: const paximus.Header(),
          footer: const paximus.Footer(),
        ),
      LegalAppShell.betterToday => (
          pageClass: 'bettertoday',
          backHref: '/bettertoday',
          backLabel: 'Back to Better Today',
          favicon: betterTodayIconSrc,
          header: const better.Header(),
          footer: const better.Footer(),
        ),
    };

    return div(classes: pageClass, [
      AppFavicon(href: favicon),
      Document.head(
        meta: {'description': description},
        children: [link(rel: 'canonical', href: '$siteUrl$path')],
      ),
      header,
      main_([
        div(classes: 'container', [
          LegalDocumentView(
            document: document,
            backHref: backHref,
            backLabel: backLabel,
          ),
        ]),
      ]),
      footer,
    ]);
  }
}
