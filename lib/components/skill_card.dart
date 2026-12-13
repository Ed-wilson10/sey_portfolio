import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/skills.dart';

class SkillCard extends StatelessComponent {
  const SkillCard({required this.group, this.index = 0, super.key});

  final SkillGroup group;
  final int index;

  @override
  Component build(BuildContext context) {
    return article(
      classes: 'skill-card',
      attributes: {
        'data-reveal': '',
        'style': '--delay: ${index * 55}ms',
      },
      [
        div(classes: 'skill-top', [
          span(classes: 'skill-icon', [_icon()]),
          span(classes: 'skill-kicker', [Component.text(group.kicker)]),
        ]),
        h3(classes: 'skill-title', [Component.text(group.title)]),
        p(classes: 'skill-description', [Component.text(group.description)]),
        div(classes: 'skill-tags', [
          for (final skill in group.skills) span(classes: 'tag', [Component.text(skill)]),
        ]),
      ],
    );
  }

  Component _icon() {
    final paths = switch (group.icon) {
      'mobile' => 'M8 2h8a2 2 0 0 1 2 2v16a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2Zm2 16h4',
      'web' => 'M3 12h18M12 3c2.5 2.6 4 5.7 4 9s-1.5 6.4-4 9c-2.5-2.6-4-5.7-4-9s1.5-6.4 4-9ZM4 8h16M4 16h16',
      'cloud' => 'M7 18a4.5 4.5 0 0 1-.6-9 6 6 0 0 1 11.5 1.5A3.8 3.8 0 0 1 17.5 18H7Z',
      'code' => 'm8 8-4 4 4 4M16 8l4 4-4 4M14 4l-4 16',
      'tools' =>
        'M14.5 6.5a3.5 3.5 0 0 0-4.8 4.2L3 17.4 6.6 21l6.7-6.7a3.5 3.5 0 0 0 4.2-4.8l-2.3 2.3-2.4-.6-.6-2.4 2.3-2.3Z',
      'spark' =>
        'm12 3 1.9 5.1L19 10l-5.1 1.9L12 17l-1.9-5.1L5 10l5.1-1.9L12 3ZM19 16l.9 2.1L22 19l-2.1.9L19 22l-.9-2.1L16 19l2.1-.9L19 16Z',
      _ => 'M12 3v18M3 12h18',
    };

    return svg(
      [
        path(
          [],
          d: paths,
          attributes: {
            'fill': 'none',
            'stroke': 'currentColor',
            'stroke-width': '1.6',
            'stroke-linecap': 'round',
            'stroke-linejoin': 'round',
          },
        ),
      ],
      viewBox: '0 0 24 24',
      attributes: {'aria-hidden': 'true'},
      classes: 'skill-svg',
    );
  }
}
