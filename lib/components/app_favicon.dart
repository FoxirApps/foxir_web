import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

/// The icon of the current page in tabs and search results.
///
/// Every page sets exactly one: there is no site-wide icon behind it, because
/// a page would then carry both.
class AppFavicon extends StatelessComponent {
  const AppFavicon({
    required this.href,
    this.type,
    super.key,
  });

  final String href;
  final String? type;

  @override
  Component build(BuildContext context) {
    final resolvedType =
        type ??
        switch (href.split('.').last) {
          'svg' => 'image/svg+xml',
          'webp' => 'image/webp',
          _ => 'image/png',
        };

    return Document.head(
      children: [
        link(rel: 'icon', type: resolvedType, href: href),
      ],
    );
  }
}
