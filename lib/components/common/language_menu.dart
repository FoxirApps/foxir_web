import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';

/// A language in its own words, and the address of the page in it.
typedef LanguageLink = ({String locale, String name, String path});

/// The page's languages in a menu that opens from the header.
///
/// A native `details` element, so it works without scripts and its links are
/// there for search engines while it is closed. It hangs from the nearest
/// positioned parent, the header's group of links.
///
/// Takes its look from the page around it through `--menu-*` properties.
class LanguageMenu extends StatelessComponent {
  const LanguageMenu({required this.languages, required this.current, super.key});

  final List<LanguageLink> languages;

  /// Locale of the page the menu is on.
  final String current;

  @override
  Component build(BuildContext context) {
    final name = languages.firstWhere((language) => language.locale == current).name;

    return .fragment([
      details(id: 'language-menu', classes: 'language-menu', [
        summary(
          attributes: {'aria-label': 'Language: $name'},
          [
            _icon(
              'M8 1.5a6.5 6.5 0 1 0 0 13a6.5 6.5 0 0 0 0-13M1.5 8h13M8 1.5c4.4 4 4.4 9 0 13M8 1.5c-4.4 4-4.4 9 0 13',
              20,
            ),
            span([.text(name)]),
            _icon('M4 6.5l4 4l4-4', 14),
          ],
        ),
        div(classes: 'language-list', [
          for (final language in languages)
            a(
              href: language.path,
              attributes: {
                'lang': language.locale,
                'hreflang': language.locale,
                if (language.locale == current) 'aria-current': 'true',
              },
              [.text(language.name)],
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
    css('.language-menu', [
      css('summary', [
        css('&').styles(
          display: .flex,
          minWidth: 44.px,
          minHeight: 44.px,
          cursor: .pointer,
          justifyContent: .center,
          alignItems: .center,
          gap: .all(8.px),
          fontWeight: .w500,
          whiteSpace: .noWrap,
          raw: {'list-style': 'none', 'border-radius': 'var(--menu-button-radius)'},
        ),
        css('&::-webkit-details-marker').styles(display: .none),
        css('&:hover').styles(raw: {'color': 'var(--menu-accent)'}),
        css('&:focus-visible').styles(
          raw: {
            'outline': '3px solid var(--menu-accent)',
            'outline-offset': '2px',
          },
        ),
        css('svg').styles(flex: const Flex(shrink: 0)),
        // Two rules: only the first part of a list gets the parent selector.
        css('span').styles(display: .none),
        css('svg:last-child').styles(display: .none),
      ]),
      css('&[open] summary').styles(raw: {'color': 'var(--menu-accent)'}),
      css('.language-list').styles(
        display: .grid,
        position: .absolute(top: 100.percent, right: .zero),
        zIndex: const ZIndex(2),
        padding: .all(10.px),
        margin: .only(top: 10.px),
        raw: {
          'border': '1px solid var(--menu-line)',
          'border-radius': 'var(--menu-radius)',
          'background': 'var(--menu-ground)',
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
          alignItems: .center,
          fontWeight: .w500,
          raw: {'border-radius': 'var(--menu-item-radius)'},
        ),
        css('&:hover').styles(raw: {'background': 'var(--menu-line)'}),
        css('&[aria-current]').styles(raw: {'color': 'var(--menu-accent)'}),
      ]),
    ]),
    css.media(betterWide, [
      css('.language-menu summary span').styles(display: .inline),
      css('.language-menu summary svg:last-child').styles(display: .block),
    ]),
  ];
}
