import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/foxir/foxir_copy.dart';
import 'foxir_arrow.dart';

/// Foxir's apps as one large row each: name, and two sentences on a line each.
/// The flying fox finds a new row by its `.app-icon`.
class FoxirApps extends StatelessComponent {
  const FoxirApps({required this.copy, super.key});

  final FoxirCopy copy;

  @override
  Component build(BuildContext context) {
    final betterToday = copy.betterToday;

    return section(
      classes: 'apps',
      attributes: {'aria-label': copy.navApps},
      [
        _row(
          name: 'Paximus',
          first: copy.paximusFirst,
          second: copy.paximusSecond,
          url: '/paximus',
          icon: paximusIconSrc,
        ),
        _row(
          name: 'Better Today?',
          first: betterToday.heroTitle,
          second: betterToday.heroAccent,
          url: betterToday.path,
          icon: '/images/optimized/bettertoday-icon-320.webp',
        ),
      ],
    );
  }

  Component _row({
    required String name,
    required String first,
    required String second,
    required String url,
    required String icon,
  }) {
    return a(classes: 'app-row', href: url, [
      img(classes: 'app-icon', src: icon, alt: '', width: 96, height: 96),
      // The names are English: a Turkish page would capitalize them with İ.
      h2(attributes: const {'lang': 'en'}, [.text(name)]),
      p([.text('$first '), const br(), .text(second)]),
      span(classes: 'app-arrow', const [FoxirArrow()]),
    ]);
  }

  static const _rule = BorderSide(style: .solid, color: foxirRule, width: Unit.pixels(2));

  @css
  static List<StyleRule> get styles => [
    css('.foxir .apps', [
      css('&').styles(border: const Border.only(top: _rule)),
      css('.app-row', [
        css('&').styles(
          display: .grid,
          border: const Border.only(bottom: _rule),
          alignItems: .center,
          gap: .all(32.px),
          color: foxirInk,
          raw: {
            'grid-template-columns': '96px minmax(0, 1fr) minmax(0, 19em) 56px',
            // 38px on a tall screen, less on a short laptop.
            'padding-block': 'clamp(20px, 11svh - 61px, 38px)',
            'font-size': '19px',
            'transition':
                'background-color 200ms ease, color 200ms ease, '
                'padding 300ms cubic-bezier(.2, .8, .2, 1)',
          },
        ),
        css('&:hover, &:focus-visible').styles(
          color: foxirBg,
          backgroundColor: foxirAccent,
          raw: {'padding-inline': '24px'},
        ),
        css('&:hover p, &:focus-visible p').styles(color: foxirBg),
        css('&:hover .app-arrow, &:focus-visible .app-arrow').styles(
          border: const Border.all(style: .solid, color: foxirBg, width: Unit.pixels(1)),
        ),
      ]),
      // Above the flying fox, which passes behind the icons.
      css('.app-icon').styles(
        position: const Position.relative(),
        zIndex: const ZIndex(3),
        width: 96.px,
        height: 96.px,
        radius: .circular(22.px),
        shadow: const BoxShadow(
          offsetX: Unit.zero,
          offsetY: Unit.zero,
          spread: Unit.pixels(2),
          color: foxirHairline,
        ),
      ),
      css('h2').styles(
        fontFamily: foxirDisplayFont,
        fontWeight: .w800,
        letterSpacing: (-0.04).em,
        lineHeight: 1.em,
        textTransform: .upperCase,
        raw: {'font-size': 'clamp(40px, 5.2vw, 76px)'},
      ),
      css('p').styles(
        color: foxirMuted,
        lineHeight: 1.4.em,
        raw: {'transition': 'color 200ms ease'},
      ),
      css('.app-arrow').styles(
        display: .flex,
        width: 56.px,
        height: 56.px,
        border: const Border.all(style: .solid, color: Color('#ffffff4d'), width: Unit.pixels(1)),
        justifyContent: .center,
        alignItems: .center,
      ),
    ]),
    css.media(const MediaQuery.screen(maxWidth: Unit.pixels(1000)), [
      css('.foxir .apps', [
        css('.app-row').styles(
          raw: {
            'grid-template-columns': '80px minmax(0, 1fr) 44px',
            'gap': '6px 20px',
            'padding-block': '28px',
            'font-size': '17px',
          },
        ),
        css('.app-icon').styles(
          width: 80.px,
          height: 80.px,
          radius: .circular(19.px),
          raw: {'grid-row': '1 / 3'},
        ),
        css('h2').styles(raw: {'align-self': 'end'}),
        css('p').styles(raw: {'grid-area': '2 / 2', 'align-self': 'start'}),
        css('.app-arrow').styles(
          width: 44.px,
          height: 44.px,
          raw: {'grid-area': '1 / 3 / 3 / 4'},
        ),
      ]),
    ]),
    css.media(const MediaQuery.screen(maxWidth: Unit.pixels(700)), [
      css('.foxir .apps', [
        css('.app-row').styles(
          raw: {
            'grid-template-columns': '72px minmax(0, 1fr)',
            'column-gap': '16px',
            'padding-block': '36px',
            'font-size': '16px',
          },
        ),
        css('.app-icon').styles(width: 72.px, height: 72.px, radius: .circular(17.px)),
        css('h2').styles(fontSize: 32.px),
        css('.app-arrow').styles(display: .none),
      ]),
    ]),
    css.media(const MediaQuery.raw('(prefers-reduced-motion: reduce)'), [
      css('.foxir .apps .app-row').styles(raw: {'transition': 'none'}),
    ]),
  ];
}
