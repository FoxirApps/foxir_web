import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';

/// Footer of the landing page and the app's legal pages.
class Footer extends StatelessComponent {
  const Footer({this.copy = betterTodayEn, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return footer([
      div(classes: 'wrap footer-inner', [
        a(href: copy.foxirPath, [.text(copy.madeBy)]),
        nav(
          attributes: const {'aria-label': 'Legal'},
          [
            a(href: betterPrivacyUrl, [.text(copy.privacyPolicy)]),
            a(href: betterTermsUrl, [.text(copy.termsOfService)]),
          ],
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday footer', [
      css('&').styles(
        border: const .only(
          top: BorderSide(style: .solid, color: betterHairline, width: Unit.pixels(1)),
        ),
      ),
      css('.footer-inner').styles(
        display: .flex,
        flexWrap: .wrap,
        justifyContent: .spaceBetween,
        gap: .all(12.px),
        color: betterMuted,
        fontSize: 0.9375.rem,
        raw: {'padding-block': '28px'},
      ),
      css('nav').styles(display: .flex, flexWrap: .wrap, gap: .all(24.px)),
      css('nav a').styles(
        color: betterInk,
        textDecoration: const TextDecoration(line: .underline),
      ),
      css('a:hover').styles(color: betterAccent),
    ]),
  ];
}
