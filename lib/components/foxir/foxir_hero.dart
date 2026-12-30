import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/foxir/foxir_copy.dart';

/// A headline of two lines, one of them in the accent color. The fox flies
/// around `.hero-slogan`.
class FoxirHero extends StatelessComponent {
  const FoxirHero({required this.headline, required this.fit, super.key});

  final Headline headline;

  /// Size next to the English home page headline, for longer lines.
  final double fit;

  @override
  Component build(BuildContext context) {
    final (:first, :second, :accentOnSecond) = headline;

    return h1(classes: 'hero', styles: Styles(raw: {'--fit': '$fit'}), [
      span(classes: 'hero-slogan', [
        span(classes: 'hero-first${accentOnSecond ? '' : ' is-accent'}', [.text(first)]),
        const .text(' '),
        const br(),
        span(classes: 'hero-second${accentOnSecond ? ' is-accent' : ''}', [.text(second)]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.foxir .hero', [
      css('&').styles(
        color: foxirInk,
        fontFamily: foxirDisplayFont,
        fontWeight: .w900,
        letterSpacing: (-0.04).em,
        lineHeight: 0.92.em,
        textTransform: .upperCase,
        raw: {
          'font-size': 'min(var(--fit) * 0.122 * min(100vw, 1440px), clamp(62px, 8.2vw, var(--cap)))',
          '--cap': '118px',
          // Gives way on short laptop screens, so the rows below stay in view.
          'padding-block': 'clamp(24px, 6.6svh, 60px) clamp(20px, 4.8svh, 44px)',
        },
      ),
      css('.hero-slogan').styles(display: .inlineBlock),
      css('.is-accent').styles(color: foxirAccent),
    ]),
  ];
}
