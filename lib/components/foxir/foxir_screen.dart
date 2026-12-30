import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import '../../constants/theme.dart';
import '../../l10n/foxir/foxir_copy.dart';
import 'foxir_flight.dart';
import 'foxir_footer.dart';
import 'foxir_header.dart';
import 'foxir_shader.dart';
import 'metadata.dart';

/// The one-screen layout of the home and contact pages: a moving ground, the
/// header, the page's own [children], the footer and the flying fox.
///
/// Styles are scoped under the `.foxir` wrapper class.
class FoxirScreen extends StatelessComponent {
  const FoxirScreen({
    required this.copy,
    required this.children,
    this.isContactPage = false,
    super.key,
  });

  final FoxirCopy copy;
  final bool isContactPage;
  final List<Component> children;

  @override
  Component build(BuildContext context) {
    return div(classes: 'foxir foxir-screen${isContactPage ? ' contact-page' : ''}', [
      Document.html(attributes: {'lang': copy.locale}),
      FoxirMetadata(copy: copy, isContactPage: isContactPage),
      const FoxirShader(id: 'foxir-screen-shader', classes: 'screen-shader'),
      FoxirHeader(copy: copy, isContactPage: isContactPage),
      main_(classes: 'foxir-gutter', children),
      const FoxirFooter(),
      const FoxirFlight(),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.foxir').styles(
      minHeight: 100.vh,
      color: foxirInk,
      backgroundColor: foxirBg,
      fontFamily: const .list([
        FontFamily('Geist'),
        FontFamilies.sansSerif,
      ]),
      raw: {
        'overflow': 'hidden',
      },
    ),
    css('.foxir.foxir-screen').styles(
      position: const Position.relative(),
      display: .flex,
      flexDirection: .column,
      raw: {'isolation': 'isolate', 'min-height': '100svh'},
    ),
    // Above the shader and the far side of the fox's loop, below the near side.
    css('.foxir-screen main').styles(
      position: const Position.relative(),
      raw: {'flex': '1'},
    ),
    css('.foxir-screen .screen-shader').styles(
      position: .absolute(left: .zero, top: .zero),
      width: 100.percent,
      height: 100.percent,
      opacity: 0.92,
      pointerEvents: .none,
    ),
    // Accents, as in İ and Ś, and the taller Asian letters need room between the
    // lines. A smaller size keeps the headline as high as the English one.
    css('.foxir:not(:lang(en)) .hero').styles(raw: {'--cap': '108px', 'line-height': '1'}),
    css('.foxir:is(:lang(ja), :lang(ko)) :is(.hero, .field-name, .contact-button)').styles(
      letterSpacing: Unit.zero,
      raw: {'word-break': 'keep-all'},
    ),
  ];
}
