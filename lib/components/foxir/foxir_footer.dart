import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';

const _links = [
  (label: 'Instagram', url: foxirInstagramUrl),
  (label: 'LinkedIn', url: linkedinUrl),
  (label: 'X', url: twitterUrl),
];

/// Shared one-line Foxir footer.
class FoxirFooter extends StatelessComponent {
  const FoxirFooter({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'foxir-footer foxir-gutter', [
      p([.text('© ${DateTime.now().year} Foxir Apps')]),
      nav(
        attributes: const {'aria-label': 'Social'},
        [
          for (final link in _links)
            a(
              href: link.url,
              target: .blank,
              attributes: const {'rel': 'noopener noreferrer'},
              [.text(link.label)],
            ),
        ],
      ),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.foxir .foxir-footer', [
      css('&').styles(
        position: const Position.relative(),
        display: .flex,
        flexWrap: .wrap,
        justifyContent: .spaceBetween,
        alignItems: .center,
        gap: Gap(column: 32.px, row: Unit.zero),
        fontSize: 0.9375.rem,
        raw: {'padding-block': '20px'},
      ),
      css('p').styles(color: foxirMuted),
      css('nav').styles(display: .flex, gap: .all(24.px)),
      css('a', [
        css('&').styles(display: .flex, minHeight: 44.px, alignItems: .center, color: foxirInk),
        css('&:hover').styles(color: foxirAccent),
      ]),
    ]),
  ];
}
