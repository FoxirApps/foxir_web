import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';
import '../common/responsive_image.dart';
import 'feature_copy.dart';

/// A promise to the future self, sealed until its day comes.
class Letters extends StatelessComponent {
  const Letters({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return section(classes: 'feature letters', [
      div(classes: 'wrap feature-row', [
        FeatureCopy(title: copy.lettersTitle, paragraphs: copy.lettersTexts),
        div(classes: 'feature-visual', [
          ResponsiveImage(
            src: '/images/bettertoday-letters.png',
            webpSrcSet:
                '/images/optimized/bettertoday-letters-960.webp 960w, '
                '/images/optimized/bettertoday-letters-1900.webp 1900w',
            sizes: '(max-width: 859px) 154vw, 1160px',
            alt: copy.lettersAlt,
            width: 1900,
            height: 1500,
            loading: MediaLoading.lazy,
          ),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.bettertoday .feature.letters', [
      css('&').styles(raw: {'padding-bottom': '0'}),
      css('.feature-visual').styles(height: 112.vw),
      css('.feature-visual img').styles(width: 154.vw),
    ]),
    css.media(betterWide, [
      css('.bettertoday .feature.letters', [
        css('.feature-visual').styles(height: 820.px),
        css('.feature-visual img').styles(
          raw: {'width': 'clamp(780px, 80.5vw, 1160px)', 'left': '59%'},
        ),
      ]),
    ]),
  ];
}
