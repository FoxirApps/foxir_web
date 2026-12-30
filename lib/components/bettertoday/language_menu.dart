import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';

/// The page's languages in a menu that opens from the header.
///
/// A native `details` element, so it works without scripts and its links are
/// there for search engines while it is closed. It hangs from the nearest
/// positioned parent, the header's group of links.
class LanguageMenu extends StatelessComponent {
  const LanguageMenu({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return .fragment([
      details(id: 'language-menu', classes: 'language-menu', [
        summary(
          attributes: {'aria-label': 'Language: ${copy.languageName}'},
          [
            _icon(
              'M8 1.5a6.5 6.5 0 1 0 0 13a6.5 6.5 0 0 0 0-13M1.5 8h13M8 1.5c4.4 4 4.4 9 0 13M8 1.5c-4.4 4-4.4 9 0 13',
              20,
            ),
            span([.text(copy.languageName)]),
            _icon('M4 6.5l4 4l4-4', 14),
          ],
        ),
        div(classes: 'language-list', [
          for (final language in betterTodayLanguages)
            a(
              href: language.path,
              attributes: {
                'lang': language.locale,
                'hreflang': language.locale,
                if (language.locale == copy.locale) 'aria-current': 'true',
              },
              [.text(language.languageName)],
            ),
        ]),
      ]),
      // Closes it the way people expect from a menu.
      script(
        content:
            '(function () { '
            "var menu = document.getElementById('language-menu'); "
            "document.addEventListener('click', function (event) { "
            'if (!menu.contains(event.target)) menu.open = false; '
            '}); '
            "document.addEventListener('keydown', function (event) { "
            "if (event.key !== 'Escape' || !menu.open) return; "
            'menu.open = false; '
            "menu.querySelector('summary').focus(); "
            '}); '
            '})();',
      ),
    ]);
  }

  Component _icon(String shape, int size) {
    return svg(
      [
        path([], d: shape),
      ],
      viewBox: '0 0 16 16',
      width: size.px,
      height: size.px,
      attributes: const {
        'aria-hidden': 'true',
        'fill': 'none',
        'stroke': 'currentColor',
        'stroke-width': '1.2',
        'stroke-linecap': 'round',
        'stroke-linejoin': 'round',
      },
    );
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .language-menu', [
      css('summary', [
        css('&').styles(
          display: .flex,
          minWidth: 44.px,
          minHeight: 44.px,
          radius: .circular(999.px),
          cursor: .pointer,
          justifyContent: .center,
          alignItems: .center,
          gap: .all(8.px),
          fontWeight: .w500,
          whiteSpace: .noWrap,
          raw: {'list-style': 'none'},
        ),
        css('&::-webkit-details-marker').styles(display: .none),
        css('&:hover').styles(color: betterAccent),
        css('&:focus-visible').styles(
          raw: {
            'outline': '3px solid ${betterAccent.value}',
            'outline-offset': '2px',
          },
        ),
        css('svg').styles(flex: const Flex(shrink: 0)),
        // Two rules: only the first part of a list gets the parent selector.
        css('span').styles(display: .none),
        css('svg:last-child').styles(display: .none),
      ]),
      css('&[open] summary').styles(color: betterAccent),
      css('.language-list').styles(
        display: .grid,
        position: .absolute(top: 100.percent, right: .zero),
        zIndex: const ZIndex(2),
        padding: .all(10.px),
        margin: .only(top: 10.px),
        border: const .all(style: .solid, color: betterHairline, width: Unit.pixels(1)),
        radius: .circular(18.px),
        backgroundColor: const Color('#1f1f25'),
        raw: {
          'width': 'min(320px, 100vw - 40px)',
          'grid-template-columns': '1fr 1fr',
          'box-shadow': '0 24px 60px rgba(0, 0, 0, 0.55)',
        },
      ),
      css('.language-list a', [
        css('&').styles(
          display: .flex,
          minHeight: 44.px,
          padding: .symmetric(horizontal: 14.px),
          radius: .circular(10.px),
          alignItems: .center,
          fontWeight: .w500,
        ),
        css('&:hover').styles(backgroundColor: betterHairline),
        css('&[aria-current]').styles(color: betterAccent),
      ]),
    ]),
    css.media(betterWide, [
      css('.bettertoday .language-menu summary span').styles(display: .inline),
      css('.bettertoday .language-menu summary svg:last-child').styles(display: .block),
    ]),
  ];
}
