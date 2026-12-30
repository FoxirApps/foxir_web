import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import '../../constants/organization.dart';
import '../../constants/theme.dart';
import '../app_favicon.dart';

const foxirHomeTitle = 'Foxir Apps: Quiet Apps for Loud Days';
const foxirContactTitle = 'Contact Foxir Apps';

const _ogImageUrl = '$siteUrl/images/foxir-og.png';
const _ogImageAlt = 'Foxir Apps. Quiet apps for loud days: Paximus and Better Today?';

/// Search, social sharing and icon metadata of the Foxir Apps pages.
class FoxirMetadata extends StatelessComponent {
  const FoxirMetadata.home({super.key})
    : path = '/',
      title = foxirHomeTitle,
      description =
          'Foxir Apps makes two quiet apps for iPhone and Android: Paximus, an OCD and anxiety tracker, '
          'and Better Today?, a one-question daily journal.',
      pageType = 'WebPage';

  const FoxirMetadata.contact({super.key})
    : path = '/contact',
      title = foxirContactTitle,
      description =
          'Get in touch with Foxir Apps, the maker of Paximus and Better Today?. '
          'Send a question, feedback or an idea with the form or by email.',
      pageType = 'ContactPage';

  final String path;
  final String title;
  final String description;

  /// The schema.org type of the page.
  final String pageType;

  @override
  Component build(BuildContext context) {
    final url = '$siteUrl$path';

    return .fragment([
      const AppFavicon(href: foxirFaviconSrc),
      Document.head(
        title: title,
        meta: {'description': description},
        children: [
          link(rel: 'canonical', href: url),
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
                  '@type': pageType,
                  '@id': '$url#page',
                  'url': url,
                  'name': title,
                  'description': description,
                  'inLanguage': 'en',
                  'isPartOf': {'@id': _webSite['@id']},
                  'about': const {'@id': foxirOrganizationId},
                  if (path == '/') 'mainEntity': _appList,
                },
              ],
            }),
          ),
        ],
      ),
    ]);
  }
}

/// Gives the site its name in search results.
const Map<String, Object> _webSite = {
  '@type': 'WebSite',
  '@id': '$siteUrl/#website',
  'url': '$siteUrl/',
  'name': 'Foxir Apps',
  'alternateName': ['Foxir', 'foxirapps.co'],
  'inLanguage': 'en',
  'publisher': {'@id': foxirOrganizationId},
};

const Map<String, Object> _appList = {
  '@type': 'ItemList',
  'itemListElement': [
    {'@type': 'ListItem', 'position': 1, 'name': 'Paximus', 'url': '$siteUrl/paximus'},
    {'@type': 'ListItem', 'position': 2, 'name': 'Better Today?', 'url': '$siteUrl/bettertoday'},
  ],
};
