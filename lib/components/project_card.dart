import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/projects.dart';
import '../data/site.dart';

class ProjectCard extends StatelessComponent {
  const ProjectCard({required this.project, this.index = 0, super.key});

  final Project project;
  final int index;

  @override
  Component build(BuildContext context) {
    return a(
      href: pageHref('projects/${project.slug}'),
      classes: 'project-card',
      attributes: {
        'data-categories': project.categories.join(' '),
        'data-reveal': '',
        'style': '--delay: ${index * 55}ms',
        'aria-label': 'View project: ${project.title}',
      },
      [
        ProjectCover(project: project),
        div(classes: 'project-body', [
          div(classes: 'project-kicker', [
            span(classes: 'project-category', [Component.text(project.categoryLabel)]),
            span(classes: 'project-year', [Component.text(project.year)]),
            if (project.status.toLowerCase().contains('progress') || project.status.toLowerCase().contains('mvp'))
              span(classes: 'status-pill', [Component.text(project.status)]),
          ]),
          h3(classes: 'project-title', [Component.text(project.title)]),
          p(classes: 'project-subtitle', [Component.text(project.subtitle)]),
          p(classes: 'project-tagline', [Component.text(project.tagline)]),
          div(classes: 'project-footer', [
            div(classes: 'project-stack', [
              for (final item in project.stack.take(3)) span(classes: 'tag', [Component.text(item)]),
            ]),
            span(classes: 'project-arrow', [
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
                attributes: {'aria-hidden': 'true'},
              ),
            ]),
          ]),
        ]),
      ],
    );
  }
}

/// Decorative project artwork used on cards and detail pages.
class ProjectCover extends StatelessComponent {
  const ProjectCover({required this.project, this.large = false, super.key});

  final Project project;
  final bool large;

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'project-cover tone-${project.tone}${large ? ' is-large' : ''}',
      attributes: {'aria-hidden': 'true'},
      [
        div([], classes: 'cover-glow'),
        div([], classes: 'cover-lines'),
        span(classes: 'cover-monogram', [Component.text(project.monogram)]),
        div(classes: 'cover-window', [
          div(classes: 'cover-window-bar', [
            span([], classes: 'window-dot'),
            span([], classes: 'window-dot'),
            span([], classes: 'window-dot'),
            span([], classes: 'window-pill'),
          ]),
          div(classes: 'cover-window-body', [
            div([], classes: 'cover-line cover-line-wide'),
            div([], classes: 'cover-line'),
            div(classes: 'cover-tiles', [
              span([], classes: 'cover-tile'),
              span([], classes: 'cover-tile'),
              span([], classes: 'cover-tile'),
            ]),
          ]),
        ]),
        span(classes: 'cover-year', [Component.text(project.year)]),
        span(classes: 'cover-tech', [Component.text(project.stack.first)]),
      ],
    );
  }
}
