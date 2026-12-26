import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import '../components/app_favicon.dart';
import '../components/bettertoday/analytics.dart';
import '../components/bettertoday/cta.dart';
import '../components/bettertoday/faq.dart';
import '../components/bettertoday/footer.dart';
import '../components/bettertoday/header.dart';
import '../components/bettertoday/hero.dart';
import '../components/bettertoday/language_offer.dart';
import '../components/bettertoday/letters.dart';
import '../components/bettertoday/masterpiece.dart';
import '../components/bettertoday/metadata.dart';
import '../components/bettertoday/week_emblem.dart';
import '../constants/theme.dart';
import '../l10n/better_today/better_today_languages.dart';

/// The Better Today app landing page, served at `/bettertoday` in English and
/// at `/bettertoday/tr` and so on in the other languages.
///
/// Styles are scoped under `.bettertoday`, which the app's legal pages share.
class BetterTodayPage extends StatelessComponent {
  const BetterTodayPage({this.copy = betterTodayEn, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return div(classes: 'bettertoday', [
      Document.html(attributes: {'lang': copy.locale}),
      BetterTodayMetadata(copy: copy),
      const AppFavicon(href: betterTodayIconSrc),
      LanguageOffer(copy: copy),
      Header(copy: copy, showLanguages: true),
      main_([
        Hero(copy: copy),
        div(id: 'features', [
          WeekEmblem(copy: copy),
          Masterpiece(copy: copy),
          Analytics(copy: copy),
          Letters(copy: copy),
        ]),
        Faq(copy: copy),
        Cta(copy: copy),
      ]),
      Footer(copy: copy),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday').styles(
      minHeight: 100.vh,
      color: betterInk,
      fontFamily: const .list([FontFamily('DM Sans'), FontFamilies.sansSerif]),
      raw: {
        // The glowing pictures are blended onto this ground. A z-index,
        // transform or filter on anything between them would cut that off.
        'isolation': 'isolate',
        'background': betterGround,
        'overflow-x': 'clip',
      },
    ),
    css('.bettertoday .wrap').styles(
      maxWidth: 1280.px,
      margin: .symmetric(horizontal: Unit.auto),
      raw: {'padding-inline': 'clamp(20px, 5vw, 40px)'},
    ),
    css('.bettertoday a:focus-visible').styles(
      radius: .circular(6.px),
      raw: {
        'outline': '3px solid ${betterAccent.value}',
        'outline-offset': '4px',
      },
    ),
    // The headline face has no Japanese or Korean. Those pages load a serif of
    // their own, set without the tight Latin tracking and kept whole at words.
    css('.bettertoday:lang(ja) :is(h1, h2), .bettertoday:lang(ko) :is(h1, h2)').styles(
      letterSpacing: Unit.zero,
      raw: {'line-height': '1.25', 'word-break': 'keep-all', 'overflow-wrap': 'anywhere'},
    ),
    css('.bettertoday:lang(ko) p').styles(raw: {'word-break': 'keep-all'}),
    css.media(const MediaQuery.raw('(prefers-reduced-motion: reduce)'), [
      css('html:has(.bettertoday)').styles(raw: {'scroll-behavior': 'auto'}),
      css('.bettertoday *').styles(raw: {'transition': 'none !important'}),
    ]),
  ];
}
