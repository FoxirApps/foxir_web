import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../constants/theme.dart';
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
    required this.metadata,
    required this.children,
    this.header = const FoxirHeader(),
    this.classes,
    super.key,
  });

  final FoxirMetadata metadata;
  final FoxirHeader header;
  final String? classes;
  final List<Component> children;

  @override
  Component build(BuildContext context) {
    return div(classes: 'foxir foxir-screen${classes == null ? '' : ' $classes'}', [
      metadata,
      const FoxirShader(id: 'foxir-screen-shader', classes: 'screen-shader'),
      header,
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
  ];
}
