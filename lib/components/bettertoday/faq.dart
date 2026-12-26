import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';

/// Short answers for people who want the facts before the store page. The
/// page's structured data repeats them.
class Faq extends StatelessComponent {
  const Faq({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return section(classes: 'wrap faq', [
      h2([.text(copy.faqTitle)]),
      div(classes: 'faq-list', [
        for (final (index, entry) in copy.faq.indexed)
          details(open: index == 0, [
            summary([.text(entry.question)]),
            p([.text(entry.answer)]),
          ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .faq', [
      css('&').styles(
        display: .grid,
        gap: .all(24.px),
        raw: {'padding-block': '56px 40px'},
      ),
      css('h2').styles(
        fontFamily: betterDisplayFont,
        fontWeight: .w400,
        letterSpacing: (-0.035).em,
        raw: {
          'font-size': 'clamp(44px, 5.3vw, 76px)',
          'line-height': '1.03',
        },
      ),
      css('details').styles(
        border: const .only(
          bottom: BorderSide(style: .solid, color: betterHairline, width: Unit.pixels(1)),
        ),
      ),
      css('summary', [
        css('&').styles(
          display: .flex,
          padding: .symmetric(vertical: 22.px),
          cursor: .pointer,
          justifyContent: .spaceBetween,
          alignItems: .baseline,
          gap: .all(24.px),
          fontSize: 1.25.rem,
          fontWeight: .w500,
          lineHeight: 1.35.em,
          raw: {'list-style': 'none'},
        ),
        css('&::-webkit-details-marker').styles(display: .none),
        css('&::after').styles(
          color: betterAccent,
          raw: {'content': '"+"'},
        ),
        css('&:hover').styles(color: betterAccent),
        css('&:focus-visible').styles(
          raw: {
            'outline': '3px solid ${betterAccent.value}',
            'outline-offset': '4px',
          },
        ),
      ]),
      css('details[open] summary::after').styles(raw: {'content': '"\\2212"'}),
      css('p').styles(
        maxWidth: 620.px,
        padding: .only(bottom: 26.px),
        color: betterMuted,
        fontSize: 1.125.rem,
        lineHeight: 1.6.em,
        raw: {'text-wrap': 'pretty'},
      ),
    ]),
    css.media(betterWide, [
      css('.bettertoday .faq').styles(
        gap: .all(40.px),
        raw: {
          'grid-template-columns': 'minmax(0, 5fr) minmax(0, 8fr)',
          'padding-block': '90px 110px',
        },
      ),
    ]),
  ];
}
