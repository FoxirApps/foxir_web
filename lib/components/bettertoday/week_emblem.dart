import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';
import '../common/responsive_image.dart';
import 'feature_copy.dart';

/// One piece of the emblem: its color and where its label sits.
///
/// [top] and [inset] are percentages of the picture, [line] is the leader
/// from the label to the crystal in the overlay's own units.
typedef _Piece = ({
  String color,
  bool left,
  double top,
  double inset,
  String line,
});

// Monday to Saturday in this order, each crystal where the app puts it.
const List<_Piece> _pieces = [
  (
    color: '#ffb51b',
    left: false,
    top: 81.6,
    inset: 11,
    line: 'M776 750L920 868H1038',
  ),
  (
    color: '#29acff',
    left: true,
    top: 24.6,
    inset: 1,
    line: 'M312 326L214 262H118',
  ),
  (
    color: '#30f1c9',
    left: false,
    top: 22.2,
    inset: 1,
    line: 'M990 288L1086 236H1182',
  ),
  (
    color: '#995bff',
    left: true,
    top: 81.6,
    inset: 11,
    line: 'M540 760L380 868H262',
  ),
  (
    color: '#ff785a',
    left: true,
    top: 60.2,
    inset: 1,
    line: 'M418 552L250 640H118',
  ),
  (
    color: '#ff49b7',
    left: false,
    top: 58.3,
    inset: 1,
    line: 'M884 532L1050 620H1182',
  ),
];

/// How the days of a week become one crystal emblem.
class WeekEmblem extends StatelessComponent {
  const WeekEmblem({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return section(classes: 'feature week-emblem', [
      div(classes: 'wrap', [
        FeatureCopy(title: copy.emblemTitle, paragraphs: [copy.emblemText]),
      ]),
      div(classes: 'emblem', [
        ResponsiveImage(
          src: '/images/bettertoday-emblem.png',
          webpSrcSet:
              '/images/optimized/bettertoday-emblem-960.webp 960w, '
              '/images/optimized/bettertoday-emblem-1900.webp 1900w',
          sizes: '(max-width: 859px) 132vw, 1060px',
          alt: copy.emblemAlt,
          width: 1900,
          height: 1555,
          loading: MediaLoading.lazy,
        ),
        svg(
          [
            for (final piece in _pieces) path([], d: piece.line),
          ],
          classes: 'emblem-lines',
          viewBox: '0 0 1300 1064',
          attributes: const {'aria-hidden': 'true'},
        ),
        for (final (index, piece) in _pieces.indexed) _label(piece, day: copy.days[index], area: copy.areas[index]),
      ]),
      p(classes: 'emblem-note', [.text(copy.emblemNote)]),
    ]);
  }

  Component _label(_Piece piece, {required String day, required String area}) {
    return div(
      classes: 'emblem-label${piece.left ? '' : ' is-right'}',
      styles: Styles(
        raw: {
          'top': '${piece.top}%',
          piece.left ? 'left' : 'right': '${piece.inset}%',
        },
      ),
      [
        span([.text(day)]),
        strong([
          i(styles: Styles(backgroundColor: Color(piece.color)), []),
          .text(area),
        ]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .feature.week-emblem').styles(raw: {'padding-top': '40px'}),
    css('.bettertoday .emblem', [
      css('&').styles(
        position: const .relative(),
        width: 132.percent,
        raw: {'margin': '-10px -16% 0'},
      ),
      css('img').styles(
        width: 100.percent,
        height: Unit.auto,
        raw: {'mix-blend-mode': 'screen'},
      ),
      css('.emblem-lines, .emblem-label').styles(display: .none),
    ]),
    css('.bettertoday .emblem-note').styles(
      margin: .only(top: (-10).px),
      color: betterMuted,
      fontSize: 1.125.rem,
      raw: {'padding-inline': 'clamp(20px, 5vw, 40px)'},
    ),
    css.media(betterWide, [
      css('.bettertoday .week-emblem .feature-copy', [
        css('&').styles(
          maxWidth: 860.px,
          margin: .symmetric(horizontal: Unit.auto),
          alignItems: .center,
          textAlign: .center,
        ),
        css('p').styles(maxWidth: 600.px),
      ]),
      css('.bettertoday .emblem', [
        css('&').styles(
          margin: .symmetric(horizontal: Unit.auto),
          raw: {'width': 'min(1060px, 100%)'},
        ),
        css('.emblem-lines').styles(
          display: .block,
          position: .absolute(top: .zero, left: .zero),
          width: 100.percent,
          height: 100.percent,
          raw: {
            'fill': 'none',
            'stroke': betterAccent.value,
            'stroke-opacity': '0.5',
            'stroke-width': '1.4',
          },
        ),
        css('.emblem-label', [
          css('&').styles(
            display: .flex,
            position: const .absolute(),
            padding: .only(bottom: 7.px),
            flexDirection: .column,
            gap: .all(3.px),
            color: betterMuted,
            fontSize: 0.9375.rem,
            lineHeight: 1.2.em,
            raw: {'transform': 'translateY(-100%)'},
          ),
          css('&.is-right').styles(alignItems: .end),
          css('strong').styles(
            display: .flex,
            alignItems: .center,
            gap: .all(9.px),
            color: betterInk,
            fontSize: 1.1875.rem,
            fontWeight: .w600,
          ),
          css('i').styles(
            width: 9.px,
            height: 9.px,
            radius: .circular(50.percent),
          ),
        ]),
      ]),
      css('.bettertoday .emblem-note').styles(
        margin: .zero,
        textAlign: .center,
      ),
    ]),
  ];
}
