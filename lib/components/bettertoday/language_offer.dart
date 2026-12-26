import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';

/// Offers the page in the visitor's own language when they opened another one.
///
/// The app shares one address for everybody. Nobody is redirected: search
/// engines and visitors stay on the page they asked for, and the line only
/// shows when the browser prefers a language the page has.
class LanguageOffer extends StatelessComponent {
  const LanguageOffer({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    final offers = {
      for (final language in betterTodayLanguages)
        language.locale.split('-').first: [language.path, language.readHere, language.locale],
    };
    return .fragment([
      a(
        id: 'language-offer',
        classes: 'language-offer',
        href: copy.path,
        attributes: const {'hidden': ''},
        const [],
      ),
      // Right after the link, so it is decided before the page is painted.
      script(
        content:
            '(function () { '
            'var offers = ${jsonEncode(offers)}; '
            'var wanted = (navigator.languages || [navigator.language]) '
            ".map(function (tag) { return String(tag).toLowerCase().split('-')[0]; }) "
            '.find(function (tag) { return offers[tag]; }); '
            "if (!wanted || wanted === '${copy.locale.split('-').first}') return; "
            "var link = document.getElementById('language-offer'); "
            'link.href = offers[wanted][0]; '
            'link.textContent = offers[wanted][1]; '
            'link.lang = link.hreflang = offers[wanted][2]; '
            'link.hidden = false; '
            '})();',
      ),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .language-offer', [
      css('&').styles(
        display: .flex,
        minHeight: 44.px,
        border: const .only(
          bottom: BorderSide(style: .solid, color: betterHairline, width: Unit.pixels(1)),
        ),
        justifyContent: .center,
        alignItems: .center,
        color: betterAccent,
        fontSize: 0.9375.rem,
        fontWeight: .w500,
      ),
      css('&[hidden]').styles(display: .none),
      css('&:hover').styles(textDecoration: const TextDecoration(line: .underline)),
    ]),
  ];
}
