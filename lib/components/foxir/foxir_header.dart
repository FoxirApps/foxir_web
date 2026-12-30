import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/foxir/foxir_languages.dart';
import '../common/language_menu.dart';
import 'foxir_mark.dart';

/// Shared Foxir Apps header: the logo, the languages and one link.
class FoxirHeader extends StatelessComponent {
  const FoxirHeader({required this.copy, this.isContactPage = false, super.key});

  final FoxirCopy copy;

  /// The contact page leads back to the apps, all others lead to it.
  final bool isContactPage;

  @override
  Component build(BuildContext context) {
    return header(classes: 'foxir-header foxir-gutter', [
      a(
        classes: 'brand',
        href: copy.homePath,
        // The smallest phones show the fox alone.
        attributes: const {'aria-label': 'Foxir Apps'},
        const [
          FoxirMark(size: 44),
          span([.text('Foxir Apps')]),
        ],
      ),
      div(classes: 'header-links', [
        LanguageMenu(
          current: copy.locale,
          languages: [
            for (final language in foxirLanguages)
              (
                locale: language.locale,
                name: language.betterToday.languageName,
                path: isContactPage ? language.contactPath : language.homePath,
              ),
          ],
        ),
        a(classes: 'header-link', href: isContactPage ? copy.homePath : copy.contactPath, [
          .text(isContactPage ? copy.navApps : copy.navContact),
        ]),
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
        whiteSpace: .noWrap,
      ),
      css('.header-links').styles(
        display: .flex,
        position: const Position.relative(),
        // The open menu covers the app icons, which are at 3.
        zIndex: const ZIndex(4),
        alignItems: .center,
        gap: .all(12.px),
        fontSize: 0.9375.rem,
        raw: {
          '--menu-accent': foxirAccent.value,
          '--menu-line': foxirRule.value,
          '--menu-ground': foxirBg.value,
          '--menu-button-radius': '0',
          '--menu-radius': '0',
          '--menu-item-radius': '0',
        },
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
          whiteSpace: .noWrap,
          raw: {'transition': 'background-color 160ms ease, border-color 160ms ease, color 160ms ease'},
        ),
        css('&:hover, &:focus-visible').styles(
          border: const Border.all(style: .solid, color: foxirAccent, width: Unit.pixels(2)),
          color: foxirBg,
          backgroundColor: foxirAccent,
        ),
      ]),
    ]),
    css.media(const MediaQuery.screen(maxWidth: Unit.pixels(479)), [
      css('.foxir .foxir-header', [
        css('&').styles(gap: .all(8.px)),
        css('.brand').styles(gap: .all(8.px)),
        css('.header-links').styles(gap: .all(4.px)),
        css('.header-link').styles(padding: .symmetric(horizontal: 14.px)),
      ]),
    ]),
    css.media(const MediaQuery.screen(maxWidth: Unit.pixels(374)), [
      css('.foxir .foxir-header .brand span').styles(display: .none),
    ]),
  ];
}
