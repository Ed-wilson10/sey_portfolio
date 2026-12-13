import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class TimelineItem extends StatelessComponent {
  const TimelineItem({
    required this.period,
    required this.title,
    required this.org,
    this.location,
    this.description,
    this.bullets = const [],
    this.tags = const [],
    this.current = false,
    this.index = 0,
    super.key,
  });

  final String period;
  final String title;
  final String org;
  final String? location;
  final String? description;
  final List<String> bullets;
  final List<String> tags;
  final bool current;
  final int index;

  @override
  Component build(BuildContext context) {
    return article(
      classes: 'timeline-item${current ? ' is-current' : ''}',
      attributes: {
        'data-reveal': '',
        'style': '--delay: ${index * 45}ms',
      },
      [
        div(classes: 'timeline-period', [
          span([], classes: 'timeline-dot'),
          span([Component.text(period)]),
        ]),
        div(classes: 'timeline-card', [
          div(classes: 'timeline-head', [
            div([
              h3(classes: 'timeline-title', [Component.text(title)]),
              p(classes: 'timeline-org', [
                Component.text(org),
                if (location != null) ...[
                  span(classes: 'timeline-sep', [Component.text('·')]),
                  Component.text(location!),
                ],
              ]),
              if (description != null) p(classes: 'timeline-description', [Component.text(description!)]),
            ]),
            if (current) span(classes: 'status-pill', [Component.text('Now')]),
          ]),
          if (bullets.isNotEmpty)
            ul(classes: 'timeline-bullets', [
              for (final bullet in bullets) li([Component.text(bullet)]),
            ]),
          if (tags.isNotEmpty)
            div(classes: 'timeline-tags', [
              for (final tag in tags) span(classes: 'tag', [Component.text(tag)]),
            ]),
        ]),
      ],
    );
  }
}
