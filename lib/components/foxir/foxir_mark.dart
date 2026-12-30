import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// The Foxir fox face, drawn inline so it stays sharp at every size.
///
/// `web/favicon.svg` and the PNG icons show the same drawing. The inner group
/// is also the head of the flying fox on the home page.
class FoxirMark extends StatelessComponent {
  const FoxirMark({required this.size, super.key});

  final double size;

  @override
  Component build(BuildContext context) {
    return svg(
      const [RawText(_face)],
      classes: 'foxir-mark',
      styles: const Styles(raw: {'display': 'block', 'flex-shrink': '0'}),
      viewBox: '-104 -104 208 208',
      width: size.px,
      height: size.px,
      attributes: const {'aria-hidden': 'true', 'focusable': 'false'},
    );
  }

  /// Drawn facing right, the direction the fox flies in, then turned to face
  /// down.
  static const _face =
      '<g transform="rotate(90)">'
      '<path d="M106 0C78 12 60 36 32 56C2 76-44 94-98 92C-72 70-46 40-34 0Z" fill="#c93a0c"/>'
      '<path d="M106 0C78-12 60-36 32-56C2-76-44-94-98-92C-72-70-46-40-34 0Z" fill="#ff5722"/>'
      '<path d="M106 0C95 5 86 12 78 21C73 8 73-8 78-21C86-12 95-5 106 0Z" fill="#fff3e8"/>'
      '<ellipse cx="28" cy="-25" rx="15" ry="9.5" transform="rotate(24 28 -25)" fill="#fff3e8"/>'
      '<ellipse cx="28" cy="25" rx="15" ry="9.5" transform="rotate(-24 28 25)" fill="#fff3e8"/>'
      '</g>';
}
