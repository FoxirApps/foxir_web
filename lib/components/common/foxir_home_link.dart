import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../foxir/foxir_mark.dart';

/// Compact breadcrumb link back to the Foxir Apps home page.
final class FoxirHomeLink extends StatelessComponent {
  const FoxirHomeLink({this.href = '/', super.key});

  /// The home page in the language of the page the link is on.
  final String href;

  @override
  Component build(BuildContext context) {
    return a(
      classes: 'foxir-home-link',
      href: href,
      // The name alone, so it reads the same on the translated pages.
      attributes: const {'aria-label': 'Foxir Apps'},
      [
        span(classes: 'foxir-home-arrow', [.text('\u2190')]),
        const FoxirMark(size: 22),
        span(classes: 'foxir-home-label', [.text('Foxir Apps')]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => [
    css('.header-brands').styles(
      display: .flex,
      minWidth: Unit.zero,
      alignItems: .center,
      gap: .all(10.px),
    ),
    css('.foxir-home-link', [
      css('&').styles(
        display: .flex,
        minHeight: 44.px,
        alignItems: .center,
        gap: .all(6.px),
        fontSize: 0.8125.rem,
        fontWeight: .w600,
        whiteSpace: .noWrap,
        raw: {'transition': 'transform 160ms ease'},
      ),
      css('span').styles(
        opacity: 0.62,
        raw: {'transition': 'opacity 160ms ease'},
      ),
      css('&:hover').styles(raw: {'transform': 'translateX(-2px)'}),
      css('&:hover span, &:focus-visible span').styles(opacity: 1),
      css('&:focus-visible').styles(
        raw: {
          'outline': '2px solid currentColor',
          'outline-offset': '4px',
          'border-radius': '4px',
        },
      ),
    ]),
    css('.foxir-home-arrow').styles(
      fontSize: 1.rem,
      lineHeight: 1.em,
    ),
    // Keeps the two logos apart at every width.
    css('.brand-divider').styles(
      opacity: 0.45,
      userSelect: .none,
    ),
    css.media(MediaQuery.screen(maxWidth: Unit.pixels(639)), [
      css('.foxir-home-label').styles(display: .none),
    ]),
    css.media(MediaQuery.screen(maxWidth: Unit.pixels(479)), [
      css('.header-brands .brand span').styles(display: .none),
    ]),
  ];
}
