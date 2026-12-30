import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';
import '../common/foxir_home_link.dart';
import '../common/language_menu.dart';

/// Header of the landing page and the app's legal pages: way back to Foxir Apps,
/// logo | links.
///
/// Stays at the top while the page scrolls, so the download is always at hand.
class Header extends StatelessComponent {
  const Header({this.copy = betterTodayEn, this.showLanguages = false, super.key});

  final BetterTodayCopy copy;

  /// Off on the legal pages, which are in English only.
  final bool showLanguages;

  @override
  Component build(BuildContext context) {
    return header([
      div(classes: 'wrap header-inner', [
        div(classes: 'header-brands', [
          FoxirHomeLink(href: copy.foxirPath),
          const span(classes: 'brand-divider', attributes: {'aria-hidden': 'true'}, [.text('/')]),
          a(
            classes: 'brand',
            href: '${copy.path}#top',
            // Phones show the icon alone.
            attributes: const {'aria-label': 'Better Today?'},
            [
              img(src: betterTodayIconSrc, alt: '', width: 40, height: 40),
              span([.text('Better Today?')]),
            ],
          ),
        ]),
        nav(
          classes: 'header-links',
          attributes: const {'aria-label': 'Better Today?'},
          [
            a(classes: 'header-features', href: '${copy.path}#features', [.text(copy.navFeatures)]),
            if (showLanguages)
              LanguageMenu(
                current: copy.locale,
                languages: [
                  for (final language in betterTodayLanguages)
                    (locale: language.locale, name: language.languageName, path: language.path),
                ],
              ),
            a(classes: 'header-cta', href: '${copy.path}#download', [.text(copy.navGetApp)]),
          ],
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday header').styles(
      position: const .sticky(top: .zero),
      zIndex: const ZIndex(10),
      // The page's own ground, thinned: unseen at the top, a veil further down.
      backgroundColor: const Color('#16161ad6'),
      raw: {
        '-webkit-backdrop-filter': 'blur(18px)',
        'backdrop-filter': 'blur(18px)',
        '--menu-accent': betterAccent.value,
        '--menu-line': betterHairline.value,
        '--menu-ground': '#1f1f25',
        '--menu-button-radius': '999px',
        '--menu-radius': '18px',
        '--menu-item-radius': '10px',
      },
    ),
    css('.bettertoday :is(#features, #download)').styles(raw: {'scroll-margin-top': '72px'}),
    css('.bettertoday .header-inner', [
      css('&').styles(
        display: .flex,
        justifyContent: .spaceBetween,
        alignItems: .center,
        gap: .all(16.px),
        raw: {'padding-block': '14px'},
      ),
      css('.brand', [
        css('&').styles(
          display: .flex,
          alignItems: .center,
          gap: .all(12.px),
          fontFamily: const .list([FontFamily('Roboto Slab'), FontFamilies.serif]),
          fontSize: 1.1875.rem,
          fontWeight: .w600,
          whiteSpace: .noWrap,
        ),
        css('img').styles(radius: .circular(10.px)),
      ]),
      css('.header-links').styles(
        display: .flex,
        position: const .relative(),
        zIndex: const ZIndex(2),
        alignItems: .center,
        gap: .all(6.px),
      ),
      css('.header-links > a').styles(
        display: .flex,
        minHeight: 44.px,
        alignItems: .center,
        fontWeight: .w500,
        whiteSpace: .noWrap,
      ),
      css('.header-links .header-features').styles(display: .none),
      css('.header-features:hover').styles(color: betterAccent),
      css('.header-cta', [
        css('&').styles(
          padding: .symmetric(horizontal: 22.px),
          radius: .circular(999.px),
          transition: const Transition('background-color', duration: Duration(milliseconds: 160)),
          color: betterOnAccent,
          fontWeight: .w600,
          backgroundColor: betterAccent,
        ),
        css('&:hover').styles(backgroundColor: const Color('#f6d9ac')),
      ]),
    ]),
    css.media(const MediaQuery.screen(maxWidth: Unit.pixels(479)), [
      css('.bettertoday .header-inner', [
        css('&').styles(gap: .all(8.px)),
        css('.brand').styles(gap: .all(9.px), fontSize: 1.0625.rem),
        css('.brand img').styles(width: 34.px, height: 34.px),
        css('.header-links .header-cta').styles(
          padding: .symmetric(horizontal: 15.px),
          fontSize: 0.9375.rem,
        ),
      ]),
    ]),
    css.media(const MediaQuery.screen(maxWidth: Unit.pixels(379)), [
      css('.bettertoday .header-inner', [
        css('.brand').styles(gap: .all(7.px), fontSize: 1.rem),
        css('.brand img').styles(width: 28.px, height: 28.px),
        css('.header-links').styles(gap: .all(Unit.zero)),
        css('.header-links .header-cta').styles(padding: .symmetric(horizontal: 13.px)),
      ]),
    ]),
    css.media(betterWide, [
      css('.bettertoday .header-inner .header-links').styles(gap: .all(28.px)),
      css('.bettertoday .header-inner .header-links .header-features').styles(display: .flex),
    ]),
  ];
}
