import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import 'foxir_mark.dart';

/// Shared Foxir Apps header: the logo and one link.
class FoxirHeader extends StatelessComponent {
  const FoxirHeader({this.isContactPage = false, super.key});

  /// The contact page leads back to the apps, all others lead to it.
  final bool isContactPage;

  @override
  Component build(BuildContext context) {
    return header(classes: 'foxir-header foxir-gutter', [
      a(classes: 'brand', href: '/', const [
        FoxirMark(size: 44),
        .text('Foxir Apps'),
      ]),
      a(classes: 'header-link', href: isContactPage ? '/' : foxirContactUrl, [
        .text(isContactPage ? 'Apps' : 'Contact'),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    // The page column that the header, the content and the footer share.
    css('.foxir .foxir-gutter').styles(
      width: 100.percent,
      maxWidth: 1440.px,
      margin: .symmetric(horizontal: Unit.auto),
      raw: {'padding-inline': 'clamp(20px, 6vw, 88px)'},
    ),
    css('.foxir a:focus-visible').styles(
      raw: {'outline': '2px solid ${foxirAccent.value}', 'outline-offset': '4px'},
    ),
    css('.foxir .foxir-header', [
      css('&').styles(
        position: const Position.relative(),
        display: .flex,
        minHeight: 88.px,
        justifyContent: .spaceBetween,
        alignItems: .center,
        gap: .all(16.px),
      ),
      css('.brand').styles(
        display: .flex,
        minHeight: 44.px,
        alignItems: .center,
        gap: .all(12.px),
        color: foxirInk,
        fontFamily: foxirDisplayFont,
        fontSize: 1.3125.rem,
        fontWeight: .w800,
        letterSpacing: (-0.02).em,
      ),
      css('.header-link', [
        css('&').styles(
          display: .flex,
          minHeight: 48.px,
          padding: .symmetric(horizontal: 22.px),
          border: const Border.all(style: .solid, color: foxirInk, width: Unit.pixels(2)),
          alignItems: .center,
          color: foxirInk,
          fontSize: 0.9375.rem,
          fontWeight: .w600,
          raw: {'transition': 'background-color 160ms ease, border-color 160ms ease, color 160ms ease'},
        ),
        css('&:hover, &:focus-visible').styles(
          border: const Border.all(style: .solid, color: foxirAccent, width: Unit.pixels(2)),
          color: foxirBg,
          backgroundColor: foxirAccent,
        ),
      ]),
    ]),
  ];
}
