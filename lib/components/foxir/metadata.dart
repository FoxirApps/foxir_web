import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import '../../constants/organization.dart';
import '../../constants/theme.dart';
import '../../l10n/foxir/foxir_languages.dart';
import '../app_favicon.dart';

const _ogImageUrl = '$siteUrl/images/foxir-og.png';
const _ogImageAlt = 'Foxir Apps. Quiet apps for loud days: Paximus and Better Today?';

/// Fonts for the scripts that the headline typeface does not cover.
const _scriptFonts = {
  'ja': 'https://fonts.googleapis.com/css2?family=Noto+Sans+JP:wght@400;600;900&display=swap',
  'ko': 'https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;600;900&display=swap',
};

/// Search, social sharing and icon metadata of the Foxir Apps pages.
class FoxirMetadata extends StatelessComponent {
  const FoxirMetadata({required this.copy, required this.isContactPage, super.key});

  final FoxirCopy copy;
  final bool isContactPage;

  String _urlOf(FoxirCopy language) => '$siteUrl${isContactPage ? language.contactPath : language.homePath}';

  @override
  Component build(BuildContext context) {
    final url = _urlOf(copy);
    final title = isContactPage ? copy.contactTitle : copy.homeTitle;
    final description = isContactPage ? copy.contactDescription : copy.homeDescription;

    return .fragment([
      const AppFavicon(href: foxirFaviconSrc),
      Document.head(
        title: title,
        meta: {'description': description},
        children: [
          link(rel: 'canonical', href: url),
          for (final language in foxirLanguages)
            link(rel: 'alternate', href: _urlOf(language), attributes: {'hreflang': language.locale}),
          link(rel: 'alternate', href: _urlOf(foxirEn), attributes: const {'hreflang': 'x-default'}),
          if (_scriptFonts[copy.locale] case final fonts?) link(rel: 'stylesheet', href: fonts),
          link(rel: 'apple-touch-icon', href: '/apple-touch-icon.png'),
          meta(attributes: const {'property': 'og:type'}, content: 'website'),
          meta(attributes: const {'property': 'og:site_name'}, content: 'Foxir Apps'),
          meta(attributes: const {'property': 'og:title'}, content: title),
          meta(attributes: const {'property': 'og:description'}, content: description),
          meta(attributes: const {'property': 'og:url'}, content: url),
          meta(attributes: const {'property': 'og:image'}, content: _ogImageUrl),
          meta(attributes: const {'property': 'og:image:width'}, content: '1200'),
          meta(attributes: const {'property': 'og:image:height'}, content: '630'),
          meta(attributes: const {'property': 'og:image:alt'}, content: _ogImageAlt),
          meta(name: 'twitter:card', content: 'summary_large_image'),
          meta(name: 'twitter:title', content: title),
          meta(name: 'twitter:description', content: description),
          meta(name: 'twitter:image', content: _ogImageUrl),
          meta(name: 'twitter:image:alt', content: _ogImageAlt),
          script(
            id: 'foxir-structured-data',
            attributes: const {'type': 'application/ld+json'},
            content: jsonEncode({
              '@context': 'https://schema.org',
              '@graph': [
                foxirOrganization,
                _webSite,
                {
                  '@type': isContactPage ? 'ContactPage' : 'WebPage',
                  '@id': '$url#page',
                  'url': url,
                  'name': title,
                  'description': description,
                  'inLanguage': copy.locale,
                  'isPartOf': {'@id': _webSite['@id']},
                  'about': const {'@id': foxirOrganizationId},
                  if (!isContactPage) 'mainEntity': _appList,
                },
              ],
            }),
          ),
        ],
      ),
    ]);
  }

  Map<String, Object> get _appList => {
    '@type': 'ItemList',
    'itemListElement': [
      {'@type': 'ListItem', 'position': 1, 'name': 'Paximus', 'url': '$siteUrl/paximus'},
      {'@type': 'ListItem', 'position': 2, 'name': 'Better Today?', 'url': '$siteUrl${copy.betterToday.path}'},
    ],
  };
}

/// Gives the site its name in search results.
const Map<String, Object> _webSite = {
  '@type': 'WebSite',
  '@id': '$siteUrl/#website',
  'url': '$siteUrl/',
  'name': 'Foxir Apps',
  'alternateName': ['Foxir', 'foxirapps.co'],
  'publisher': {'@id': foxirOrganizationId},
};
