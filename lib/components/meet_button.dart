import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// The "Meet Sey" pill with a rolling label, gradient border, and particles.
class MeetButton extends StatelessComponent {
  const MeetButton({this.href = 'about/', this.label = 'Meet Sey', super.key});

  final String href;
  final String label;

  @override
  Component build(BuildContext context) {
    const dots = [
      (cx: '26', cy: '5', r: '2.1', delay: '0.00s', offset: '-9px'),
      (cx: '58', cy: '3', r: '1.5', delay: '0.06s', offset: '7px'),
      (cx: '92', cy: '6', r: '2.4', delay: '0.12s', offset: '-6px'),
      (cx: '126', cy: '3', r: '1.6', delay: '0.18s', offset: '8px'),
      (cx: '160', cy: '6', r: '2.0', delay: '0.24s', offset: '-8px'),
      (cx: '198', cy: '4', r: '1.4', delay: '0.30s', offset: '6px'),
      (cx: '232', cy: '7', r: '2.2', delay: '0.36s', offset: '-7px'),
      (cx: '238', cy: '44', r: '1.6', delay: '0.12s', offset: '9px'),
      (cx: '210', cy: '59', r: '2.0', delay: '0.20s', offset: '-8px'),
      (cx: '174', cy: '57', r: '1.4', delay: '0.28s', offset: '7px'),
      (cx: '134', cy: '60', r: '2.3', delay: '0.34s', offset: '-9px'),
      (cx: '94', cy: '58', r: '1.6', delay: '0.40s', offset: '8px'),
      (cx: '54', cy: '60', r: '2.0', delay: '0.46s', offset: '-6px'),
      (cx: '22', cy: '48', r: '1.5', delay: '0.52s', offset: '7px'),
    ];

    return a(
      [
        span(classes: 'meet-label', [
          span(classes: 'meet-label-default', [Component.text(label)]),
          span(classes: 'meet-label-hover', [
            Component.text("Let's go"),
          ]),
        ]),
        span(classes: 'meet-icon', [
          svg(
            [
              path(
                [],
                d: 'M5 12h13M13 6l6 6-6 6',
                attributes: {
                  'fill': 'none',
                  'stroke': 'currentColor',
                  'stroke-width': '1.8',
                  'stroke-linecap': 'round',
                  'stroke-linejoin': 'round',
                },
              ),
            ],
            viewBox: '0 0 24 24',
            classes: 'meet-arrow',
            attributes: {'aria-hidden': 'true'},
          ),
        ]),
        svg(
          [
            for (final dot in dots)
              circle(
                [],
                cx: dot.cx,
                cy: dot.cy,
                r: dot.r,
                fill: const Color('#54C5F8'),
                attributes: {'opacity': '0.8'},
                styles: Styles(
                  raw: {
                    '--particle-offset': dot.offset,
                    'animation-delay': dot.delay,
                  },
                ),
              ),
          ],
          classes: 'meet-particles',
          viewBox: '0 0 260 64',
          attributes: {
            'preserveAspectRatio': 'none',
            'aria-hidden': 'true',
            'focusable': 'false',
          },
        ),
      ],
      href: href,
      classes: 'meet-button',
      attributes: {
        'aria-label': 'Meet Sey — go to the about page',
      },
    );
  }
}
