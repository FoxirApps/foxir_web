import 'dart:math' as math;

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';
import 'store_buttons.dart';

/// Closing call with the store buttons.
class Cta extends StatelessComponent {
  const Cta({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return section(id: 'download', classes: 'wrap cta', [
      img(
        classes: 'cta-icon',
        src: '/images/optimized/bettertoday-icon-320.webp',
        alt: '',
        width: 320,
        height: 320,
        loading: MediaLoading.lazy,
      ),
      h2(styles: Styles(raw: {'font-size': _headlineSize}), [
        .text('${copy.closingLines.first} '),
        br(),
        .text(copy.closingLines.last),
      ]),
      const StoreButtons(),
    ]);
  }

  /// Keeps each line of the headline whole in every language: the longest line
  /// fills the page, up to the size it has on a wide screen.
  String get _headlineSize {
    // Average advance of a letter in em. Japanese and Korean fill the square.
    double widthOf(String line) => line.runes.fold(0, (sum, rune) => sum + (rune >= 0x1100 ? 1 : 0.45));
    final width = copy.closingLines.map(widthOf).reduce(math.max);
    return 'min(${math.min(11, 87 / width).toStringAsFixed(2)}vw, ${math.min(112, 1150 / width).round()}px)';
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .cta', [
      css('&').styles(
        display: .flex,
        flexDirection: .column,
        alignItems: .center,
        gap: .all(26.px),
        textAlign: .center,
        raw: {'padding-block': '28px 84px'},
      ),
      css('.cta-icon').styles(
        width: 104.px,
        height: 104.px,
        radius: .circular(24.px),
      ),
      css('h2').styles(
        fontFamily: betterDisplayFont,
        fontWeight: .w400,
        letterSpacing: (-0.042).em,
        raw: {'line-height': '1'},
      ),
      css('.store-badge-img').styles(raw: {'height': 'min(64px, 12.4vw)'}),
    ]),
    css.media(betterWide, [
      css('.bettertoday .cta', [
        css('&').styles(
          gap: .all(36.px),
          raw: {'padding-block': '36px 140px'},
        ),
        css('.cta-icon').styles(
          width: 128.px,
          height: 128.px,
          radius: .circular(30.px),
        ),
      ]),
    ]),
  ];
}
