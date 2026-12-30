import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';

/// A headline of two lines, the first in the accent color. The fox flies around
/// `.hero-slogan`.
class FoxirHero extends StatelessComponent {
  const FoxirHero({required this.accent, required this.rest, super.key});

  final String accent;
  final String rest;

  @override
  Component build(BuildContext context) {
    return h1(classes: 'hero', [
      span(classes: 'hero-slogan', [
        span(classes: 'hero-accent', [.text(accent)]),
        const .text(' '),
        const br(),
        span(classes: 'hero-rest', [.text(rest)]),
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
          'font-size': 'min(12.2vw, clamp(62px, 8.2vw, 118px))',
          // Gives way on short laptop screens, so the rows below stay in view.
          'padding-block': 'clamp(24px, 6.6svh, 60px) clamp(20px, 4.8svh, 44px)',
        },
      ),
      css('.hero-slogan').styles(display: .inlineBlock),
      css('.hero-accent').styles(color: foxirAccent),
    ]),
  ];
}
