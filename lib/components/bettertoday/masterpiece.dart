import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';
import '../common/responsive_image.dart';
import 'feature_copy.dart';

/// The year screen of the app, with its weeks streaming out into a wall.
class Masterpiece extends StatelessComponent {
  const Masterpiece({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return section(classes: 'feature masterpiece', [
      div(classes: 'wrap', [
        FeatureCopy(title: copy.masterpieceTitle, paragraphs: copy.masterpieceTexts),
      ]),
      div(classes: 'masterpiece-scene', [
        ResponsiveImage(
          classes: 'masterpiece-wall',
          src: '/images/bettertoday-year-wall.png',
          webpSrcSet:
              '/images/optimized/bettertoday-year-wall-1300.webp 1300w, '
              '/images/optimized/bettertoday-year-wall-2600.webp 2600w',
          sizes: '(max-width: 859px) 316vw, 1860px',
          alt: '',
          width: 2600,
          height: 1544,
          loading: MediaLoading.lazy,
        ),
        ResponsiveImage(
          classes: 'masterpiece-phone',
          src: '/images/bettertoday-masterpiece.png',
          webpSrcSet:
              '/images/optimized/bettertoday-masterpiece-520.webp 520w, '
              '/images/optimized/bettertoday-masterpiece-900.webp 900w',
          sizes: '(max-width: 859px) 86vw, 508px',
          alt: copy.masterpieceAlt,
          width: 900,
          height: 1500,
          loading: MediaLoading.lazy,
        ),
      ]),
    ]);
  }

  // The phone hides the far end of the wall, so both keep their places inside
  // the scene in percent and only the scene itself changes size.
  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .feature.masterpiece').styles(padding: .only(top: 36.px)),
    css('.bettertoday .masterpiece-scene', [
      css('&').styles(
        position: const .relative(left: Unit.vw(-100)),
        width: 316.vw,
        height: 148.vw,
        margin: .only(top: (-10).vw),
      ),
      css('img').styles(height: Unit.auto),
      css('.masterpiece-wall').styles(
        position: .absolute(top: .zero, left: .zero),
        width: 100.percent,
        raw: {
          'mix-blend-mode': 'screen',
          'mask-image': 'linear-gradient(#000 70%, transparent 94%)',
        },
      ),
      css('.masterpiece-phone').styles(
        position: .absolute(top: 9.9.vw, left: 28.1.percent),
        width: 27.3.percent,
      ),
    ]),
    css.media(betterWide, [
      css('.bettertoday .feature.masterpiece', [
        css('&').styles(
          height: 920.px,
          padding: .only(top: 270.px),
          margin: .only(top: 30.px),
        ),
        css('.feature-copy').styles(raw: {'max-width': 'min(400px, 36vw)'}),
        css('.masterpiece-scene').styles(
          position: const .absolute(),
          width: 1860.px,
          height: 1105.px,
          margin: .zero,
          raw: {
            'top': 'calc(50% - 508px)',
            'left': 'calc(50% - 640px)',
          },
        ),
        css('.masterpiece-phone').styles(raw: {'top': '5.3%'}),
      ]),
    ]),
    css.media(const MediaQuery.screen(minWidth: Unit.pixels(1200)), [
      css('.bettertoday .feature.masterpiece .masterpiece-scene').styles(
        raw: {'left': 'calc(50% - 780px)'},
      ),
    ]),
  ];
}
