import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';

/// Headline and short text of one feature.
///
/// Its styles also hold the frame all features share: `.feature` is the
/// section, `.feature-row` sets the copy beside a `.feature-visual`. A feature
/// that departs from it selects itself with both classes (`.feature.letters`),
/// because the stylesheet follows the file names and may put it first.
class FeatureCopy extends StatelessComponent {
  const FeatureCopy({
    required this.title,
    required this.paragraphs,
    super.key,
  });

  final String title;
  final List<String> paragraphs;

  @override
  Component build(BuildContext context) {
    return div(classes: 'feature-copy', [
      h2([.text(title)]),
      for (final paragraph in paragraphs) p([.text(paragraph)]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .feature', [
      css('&').styles(
        position: const .relative(),
        padding: .symmetric(vertical: 36.px),
      ),
      css('.feature-row').styles(display: .grid, gap: .all(8.px)),
      css('.feature-visual').styles(position: const .relative()),
      css('.feature-visual img').styles(
        position: .absolute(top: 50.percent, left: 50.percent),
        height: Unit.auto,
        raw: {
          'max-width': 'none',
          'transform': 'translate(-50%, -50%)',
          // Lets the picture melt into the ground instead of ending in a line.
          'mask-image':
              'linear-gradient(90deg, transparent, #000 9%, #000 91%, transparent), '
              'linear-gradient(transparent, #000 6%, #000 94%, transparent)',
          'mask-composite': 'intersect',
        },
      ),
    ]),
    css('.bettertoday .feature-copy', [
      css('&').styles(
        display: .flex,
        position: const .relative(),
        zIndex: const ZIndex(1),
        maxWidth: 470.px,
        flexDirection: .column,
        gap: .all(22.px),
      ),
      css('h2').styles(
        fontFamily: betterDisplayFont,
        fontWeight: .w400,
        letterSpacing: (-0.035).em,
        raw: {
          'font-size': 'clamp(44px, 5.3vw, 76px)',
          'line-height': '1.03',
          'text-wrap': 'balance',
        },
      ),
      css('p').styles(
        color: betterMuted,
        raw: {
          'font-size': 'clamp(18px, 1.45vw, 20px)',
          'line-height': '1.6',
          'text-wrap': 'pretty',
        },
      ),
    ]),
    css.media(betterWide, [
      css('.bettertoday .feature', [
        css('&').styles(padding: .symmetric(vertical: 60.px)),
        css('.feature-row').styles(
          minHeight: 820.px,
          alignItems: .center,
          gap: .all(40.px),
          raw: {'grid-template-columns': 'minmax(0, 5fr) minmax(0, 8fr)'},
        ),
        css('.feature-visual').styles(height: 820.px),
      ]),
    ]),
  ];
}
