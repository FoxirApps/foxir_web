import 'theme.dart';

/// Public address of the site, without a trailing slash.
const siteUrl = 'https://foxirapps.co';

/// Every page points at the same publisher through this identifier.
const foxirOrganizationId = '$siteUrl/#organization';

/// Foxir Apps as schema.org data, for search engines and assistants.
const Map<String, Object> foxirOrganization = {
  '@type': 'Organization',
  '@id': foxirOrganizationId,
  'name': 'Foxir Apps',
  'url': '$siteUrl/',
  'logo': {
    '@type': 'ImageObject',
    'url': '$siteUrl/images/foxir-logo.png',
    'width': 512,
    'height': 512,
  },
  'email': foxirEmail,
  'sameAs': [foxirInstagramUrl, linkedinUrl, twitterUrl, youtubeUrl],
};
