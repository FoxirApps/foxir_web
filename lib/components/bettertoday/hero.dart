import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';
import '../common/responsive_image.dart';
import 'store_buttons.dart';

/// Opening message beside the app's home screen.
class Hero extends StatelessComponent {
  const Hero({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return section(id: 'top', classes: 'wrap hero', [
      div(classes: 'hero-copy', [
        h1([
          .text('${copy.heroTitle} '),
          span([.text(copy.heroAccent)]),
        ]),
        p([.text(copy.heroText)]),
        const StoreButtons(alignStart: true),
      ]),
      div(classes: 'hero-phone', [
        div(classes: 'hero-screen', [
          ResponsiveImage(
            src: '/images/bettertoday-home.png',
            webpSrcSet:
                '/images/optimized/bettertoday-home-420.webp 420w, '
                '/images/optimized/bettertoday-home-840.webp 840w',
            sizes: '306px',
            alt: copy.heroAlt,
            width: 1320,
            height: 2868,
            attributes: const {'fetchpriority': 'high'},
          ),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .hero', [
      css('&').styles(
        display: .grid,
        alignItems: .center,
        gap: .all(52.px),
        raw: {'padding-block': '36px 72px'},
      ),
      css('.hero-copy').styles(
        display: .flex,
        flexDirection: .column,
        gap: .all(28.px),
      ),
      css('h1').styles(
        fontFamily: betterDisplayFont,
        fontWeight: .w400,
        letterSpacing: (-0.04).em,
        raw: {
          'font-size': 'clamp(50px, 6.6vw, 92px)',
          'line-height': '1.02',
          'text-wrap': 'balance',
        },
      ),
      css('h1 span').styles(display: .block, color: betterAccent),
      css('p').styles(
        maxWidth: 470.px,
        color: betterMuted,
        raw: {
          'font-size': 'clamp(18px, 1.55vw, 21px)',
          'line-height': '1.6',
          'text-wrap': 'pretty',
        },
      ),
      css('.store-badge-img').styles(raw: {'height': 'min(52px, 12vw)'}),
      css('.hero-phone').styles(
        padding: .all(4.px),
        margin: .symmetric(horizontal: Unit.auto),
        radius: .circular(58.px),
        raw: {
          'width': 'min(330px, 76vw)',
          'background':
              'linear-gradient(130deg, #8c7a60, #e8d2ae 9%, #6e5a3e 24%, '
              '#c9ac80 52%, #f3e3c8 74%, #6b583f)',
          'box-shadow':
              '0 0 0 1px rgba(255, 255, 255, 0.07), '
              '0 30px 70px rgba(0, 0, 0, 0.4)',
        },
      ),
      css('.hero-screen').styles(
        padding: .all(8.px),
        radius: .circular(54.px),
        backgroundColor: const Color('#080807'),
      ),
      css('.hero-screen img').styles(
        width: 100.percent,
        height: Unit.auto,
        radius: .circular(46.px),
      ),
    ]),
    css.media(betterWide, [
      css('.bettertoday .hero').styles(
        gap: .all(48.px),
        raw: {
          'grid-template-columns': 'minmax(0, 1fr) minmax(0, 0.72fr)',
          'padding-block': '56px 120px',
        },
      ),
    ]),
  ];
}
