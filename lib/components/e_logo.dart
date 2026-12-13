import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// A Flutter-inspired app-icon tile with a slanted "E" ribbon mark.
class ELogo extends StatelessComponent {
  const ELogo({this.size = 32, this.title, this.gradientId = 'e-mark', super.key});

  final double size;

  /// When provided the SVG is exposed to assistive technology.
  final String? title;

  /// Keeps the SVG gradient ids unique when the mark appears more than once.
  final String gradientId;

  @override
  Component build(BuildContext context) {
    final tile = '$gradientId-tile';
    final glow = '$gradientId-glow';

    return svg(
      [
        if (title != null) Component.element(tag: 'title', children: [Component.text(title!)]),
        Component.element(
          tag: 'defs',
          children: [
            Component.element(
              tag: 'linearGradient',
              attributes: {
                'id': tile,
                'x1': '6',
                'y1': '2',
                'x2': '58',
                'y2': '64',
                'gradientUnits': 'userSpaceOnUse',
              },
              children: [
                Component.element(
                  tag: 'stop',
                  attributes: {'offset': '0', 'stop-color': '#0b6bd6'},
                ),
                Component.element(
                  tag: 'stop',
                  attributes: {'offset': '0.55', 'stop-color': '#0553b1'},
                ),
                Component.element(
                  tag: 'stop',
                  attributes: {'offset': '1', 'stop-color': '#01579b'},
                ),
              ],
            ),
            Component.element(
              tag: 'radialGradient',
              attributes: {'id': glow, 'cx': '0', 'cy': '0', 'r': '1'},
              children: [
                Component.element(
                  tag: 'stop',
                  attributes: {
                    'offset': '0',
                    'stop-color': '#54c5f8',
                    'stop-opacity': '0.5',
                  },
                ),
                Component.element(
                  tag: 'stop',
                  attributes: {
                    'offset': '1',
                    'stop-color': '#54c5f8',
                    'stop-opacity': '0',
                  },
                ),
              ],
            ),
          ],
        ),
        rect(
          const [],
          attributes: {
            'x': '1',
            'y': '1',
            'width': '62',
            'height': '62',
            'rx': '15',
            'fill': 'url(#$tile)',
            'stroke': '#ffffff',
            'stroke-opacity': '0.22',
            'stroke-width': '1.5',
          },
        ),
        rect(
          const [],
          attributes: {
            'x': '1',
            'y': '1',
            'width': '62',
            'height': '62',
            'rx': '15',
            'fill': 'url(#$glow)',
          },
        ),
        path([], d: 'M16 9h14l-9 46H7Z', fill: const Color('#54C5F8')),
        path([], d: 'M29 9h27l-6 12H24Z', fill: const Color('#FFFFFF')),
        path([], d: 'M25 26h24l-6 12H20Z', fill: const Color('#EAF7FF')),
        path([], d: 'M21 43h22l-6 12H15Z', fill: const Color('#9ADFFF')),
      ],
      viewBox: '0 0 64 64',
      width: size.px,
      height: size.px,
      attributes: {
        'aria-hidden': title == null ? 'true' : 'false',
        'focusable': 'false',
      },
      classes: 'e-logo',
    );
  }
}
