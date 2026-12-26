import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import '../../constants/theme.dart';
import '../../l10n/better_today/better_today_languages.dart';

const _siteUrl = 'https://foxirapps.co';
const _ogImageUrl = '$_siteUrl/images/bettertoday-og-v2.png';

/// The app and its maker are one thing in every language, so each page points
/// at the same two identifiers.
const _publisherId = '$_siteUrl/#organization';
const _appId = '$_siteUrl/bettertoday#app';

/// Fonts for the scripts the headline typeface does not cover.
const _scriptFonts = {
  'ja': 'https://fonts.googleapis.com/css2?family=Noto+Serif+JP&display=swap',
  'ko': 'https://fonts.googleapis.com/css2?family=Noto+Serif+KR&display=swap',
};

/// Page-specific search, social sharing, and app metadata.
class BetterTodayMetadata extends StatelessComponent {
  const BetterTodayMetadata({required this.copy, super.key});

  final BetterTodayCopy copy;

  /// Headlines carry invisible marks that steer where a line breaks.
  static String _plain(String text) => text.replaceAll('\u00A0', ' ').replaceAll(RegExp('[\u200B\u2060]'), '');

  static String _urlOf(BetterTodayCopy language) => '$_siteUrl${language.path}';

  @override
  Component build(BuildContext context) {
    final url = _urlOf(copy);
    final title = copy.pageTitle;
    final description = copy.pageDescription;
    final imageAlt = _plain('Better Today? ${copy.heroTitle} ${copy.heroAccent} ${copy.emblemAlt}.');

    return Document.head(
      title: title,
      meta: {'description': description},
      children: [
        link(rel: 'canonical', href: url),
        for (final language in betterTodayLanguages)
          link(rel: 'alternate', href: _urlOf(language), attributes: {'hreflang': language.locale}),
        link(rel: 'alternate', href: _urlOf(betterTodayEn), attributes: const {'hreflang': 'x-default'}),
        if (_scriptFonts[copy.locale] case final fonts?) link(rel: 'stylesheet', href: fonts),
        meta(attributes: const {'property': 'og:type'}, content: 'website'),
        meta(attributes: const {'property': 'og:site_name'}, content: 'Better Today?'),
        meta(attributes: const {'property': 'og:title'}, content: title),
        meta(attributes: const {'property': 'og:description'}, content: description),
        meta(attributes: const {'property': 'og:url'}, content: url),
        meta(attributes: const {'property': 'og:image'}, content: _ogImageUrl),
        meta(attributes: const {'property': 'og:image:width'}, content: '1200'),
        meta(attributes: const {'property': 'og:image:height'}, content: '630'),
        meta(attributes: const {'property': 'og:image:alt'}, content: imageAlt),
        meta(name: 'twitter:card', content: 'summary_large_image'),
        meta(name: 'twitter:title', content: title),
        meta(name: 'twitter:description', content: description),
        meta(name: 'twitter:image', content: _ogImageUrl),
        meta(name: 'twitter:image:alt', content: imageAlt),
        meta(name: 'apple-itunes-app', content: 'app-id=6748441674, app-argument=$url'),
        script(
          id: 'better-today-structured-data',
          attributes: const {'type': 'application/ld+json'},
          content: jsonEncode(_structuredData(url)),
        ),
      ],
    );
  }

  /// What the page is about, for search engines and assistants.
  ///
  /// Only what the page or the stores say as well. The app needs a
  /// subscription, so there is no offer with a price of 0, and no rating is
  /// claimed.
  Map<String, Object> _structuredData(String url) => {
    '@context': 'https://schema.org',
    '@graph': [
      {
        '@type': 'Organization',
        '@id': _publisherId,
        'name': 'Foxir Apps',
        'url': _siteUrl,
        'email': foxirEmail,
        'sameAs': [foxirInstagramUrl, linkedinUrl, twitterUrl, youtubeUrl],
      },
      {
        '@type': 'WebPage',
        '@id': url,
        'url': url,
        'name': copy.pageTitle,
        'description': copy.pageDescription,
        'inLanguage': copy.locale,
        'primaryImageOfPage': {
          '@type': 'ImageObject',
          'url': _ogImageUrl,
          'width': 1200,
          'height': 630,
        },
        'mainEntity': {'@id': _appId},
        'publisher': {'@id': _publisherId},
      },
      {
        '@type': 'MobileApplication',
        '@id': _appId,
        'name': 'Better Today?',
        'alternateName': ['Better Today', 'Better Today? – Daily Growth'],
        'url': _urlOf(betterTodayEn),
        'description': copy.faq.first.answer,
        'applicationCategory': 'HealthApplication',
        'applicationSubCategory': 'Habit tracker and journal',
        'operatingSystem': 'iOS, Android',
        'image': _ogImageUrl,
        'screenshot': [
          '$_siteUrl/images/bettertoday-home.png',
          '$_siteUrl/images/bettertoday-masterpiece.png',
          '$_siteUrl/images/bettertoday-analytics.png',
        ],
        'featureList': [
          _plain('${copy.emblemTitle}: ${copy.emblemText}'),
          _plain('${copy.masterpieceTitle}: ${copy.masterpieceTexts.first}'),
          _plain('${copy.analyticsTitle}: ${copy.analyticsTexts.first}'),
          _plain('${copy.lettersTitle}: ${copy.lettersTexts.first}'),
        ],
        'inLanguage': _appLanguages,
        'installUrl': [betterAppStoreUrl, betterPlayStoreUrl],
        'sameAs': [
          betterAppStoreUrl,
          betterPlayStoreUrl,
          betterTiktokUrl,
          betterInstagramUrl,
        ],
        'publisher': {'@id': _publisherId},
      },
      {
        '@type': 'FAQPage',
        '@id': '$url#faq',
        'inLanguage': copy.locale,
        'mainEntity': [
          for (final entry in copy.faq)
            {
              '@type': 'Question',
              'name': entry.question,
              'acceptedAnswer': {'@type': 'Answer', 'text': entry.answer},
            },
        ],
      },
    ],
  };
}

/// The languages of the app itself, more than the page has.
const _appLanguages = [
  'ar', 'cs', 'de', 'en', 'es', 'fr', 'hi', 'id', 'it', 'ja', 'ko', //
  'nl', 'pl', 'pt-BR', 'ru', 'sv', 'th', 'tr', 'uk', 'vi', 'zh-Hans', 'zh-Hant',
];
