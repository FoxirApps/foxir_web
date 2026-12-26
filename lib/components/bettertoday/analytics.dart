import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';
import '../common/responsive_image.dart';
import 'feature_copy.dart';

/// The analytics screens: better days, weekly rhythm and shifting focus.
class Analytics extends StatelessComponent {
  const Analytics({required this.copy, super.key});

  final BetterTodayCopy copy;

  @override
  Component build(BuildContext context) {
    return section(classes: 'feature analytics', [
      div(classes: 'wrap feature-row', [
        FeatureCopy(title: copy.analyticsTitle, paragraphs: copy.analyticsTexts),
        div(classes: 'feature-visual', [
          ResponsiveImage(
            src: '/images/bettertoday-analytics.png',
            webpSrcSet:
                '/images/optimized/bettertoday-analytics-960.webp 960w, '
                '/images/optimized/bettertoday-analytics-1900.webp 1900w',
            sizes: '(max-width: 859px) 160vw, 1200px',
            alt: copy.analyticsAlt,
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
    css('.bettertoday .feature.analytics', [
      css('.feature-visual').styles(height: 118.vw),
      css('.feature-visual img').styles(width: 160.vw),
    ]),
    css.media(betterWide, [
      css('.bettertoday .feature.analytics', [
        css('.feature-row').styles(
          raw: {'grid-template-columns': 'minmax(0, 8fr) minmax(0, 5fr)'},
        ),
        css('.feature-visual').styles(height: 820.px, raw: {'order': '-1'}),
        css('.feature-visual img').styles(
          raw: {'width': 'clamp(860px, 84vw, 1200px)', 'left': '44%'},
        ),
      ]),
    ]),
  ];
}
