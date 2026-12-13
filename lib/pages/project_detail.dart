import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/project_card.dart';
import '../components/section.dart';
import '../data/projects.dart';
import '../data/site.dart';

class ProjectDetailPage extends StatelessComponent {
  const ProjectDetailPage({required this.project, super.key});

  final Project project;

  @override
  Component build(BuildContext context) {
    final index = projects.indexWhere((item) => item.slug == project.slug);
    final next = projects[(index + 1) % projects.length];

    return div(classes: 'page project-detail-page', [
      pageMeta(
        title: '${project.title} — ${project.subtitle} | Emmanuel Sey',
        description: project.summary,
        path: '/projects/${project.slug}',
        type: 'article',
      ),
      section(
        classes: 'detail-hero',
        attributes: {'aria-labelledby': 'project-title'},
        [
          div(classes: 'container', [
            nav(
              classes: 'breadcrumb',
              attributes: {'aria-label': 'Breadcrumb'},
              [
                a(href: './', [Component.text('Home')]),
                span([Component.text('/')]),
                a(href: pageHref('/projects'), [Component.text('Projects')]),
                span([Component.text('/')]),
                span(attributes: {'aria-current': 'page'}, [Component.text(project.title)]),
              ],
            ),
            div(classes: 'detail-kicker', [
              span(classes: 'project-category', [Component.text(project.categoryLabel)]),
              span(classes: 'project-year', [Component.text(project.year)]),
              span(classes: 'status-pill', [Component.text(project.status)]),
            ]),
            h1(id: 'project-title', classes: 'detail-title', [Component.text(project.title)]),
            p(classes: 'detail-tagline', [Component.text(project.tagline)]),
            div(classes: 'detail-actions', [
              for (final link in project.links) _link(link),
            ]),
          ]),
          div(classes: 'container detail-cover-wrap', [
            ProjectCover(project: project, large: true),
          ]),
        ],
      ),
      section(
        classes: 'section detail-body',
        attributes: {'aria-label': 'Project details'},
        [
          div(classes: 'container detail-layout', [
            article(classes: 'detail-content', [
              div(classes: 'detail-block', [
                span(classes: 'eyebrow', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('The short version'),
                ]),
                h2([Component.text(project.summary)]),
              ]),
              div(classes: 'detail-block', [
                h3([Component.text('What it is')]),
                p([Component.text(project.overview)]),
              ]),
              div(classes: 'detail-block', [
                h3([Component.text('What I built')]),
                ul(classes: 'detail-list', [
                  for (final highlight in project.highlights) li([Component.text(highlight)]),
                ]),
              ]),
              div(classes: 'outcome-card', [
                span(classes: 'card-label', [Component.text('Outcome')]),
                strong([Component.text(project.outcome)]),
                p([
                  Component.text(
                    'Built as ${project.role.toLowerCase()}. Scope, stack, and status are listed in the project facts.',
                  ),
                ]),
              ]),
              div(classes: 'detail-block', [
                h3([Component.text('Stack')]),
                div(classes: 'detail-stack', [
                  for (final item in project.stack) span(classes: 'tag tag-lg', [Component.text(item)]),
                ]),
              ]),
            ]),
            aside(classes: 'detail-sidebar', [
              div(classes: 'fact-card', [
                span(classes: 'card-label', [Component.text('Project facts')]),
                _fact('Role', project.role),
                _fact('Year', project.year),
                _fact('Status', project.status),
                _fact('Type', project.categoryLabel),
                _fact('Built with', project.stack.join(', ')),
              ]),
              div(classes: 'fact-card fact-links', [
                span(classes: 'card-label', [Component.text('Project links')]),
                for (final link in project.links) _link(link, compact: true),
                a(
                  href: pageHref('/contact'),
                  classes: 'text-link',
                  [Component.text('Ask about this project'), Component.text('↗')],
                ),
              ]),
            ]),
          ]),
        ],
      ),
      section(classes: 'section next-project-section', [
        div(classes: 'container', [
          a(
            href: pageHref('projects/${next.slug}'),
            classes: 'next-project',
            attributes: {'data-reveal': ''},
            [
              div([
                span(classes: 'card-label', [Component.text('Next project')]),
                h2([Component.text(next.title)]),
                p([Component.text(next.subtitle)]),
              ]),
              span(classes: 'next-arrow', [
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
            ],
          ),
        ]),
      ]),
    ]);
  }

  Component _fact(String label, String value) {
    return div(classes: 'fact-row', [
      span([Component.text(label)]),
      strong([Component.text(value)]),
    ]);
  }

  Component _link(ProjectLink link, {bool compact = false}) {
    if (link.url != null) {
      return a(
        href: link.url!,
        target: Target.blank,
        classes: 'detail-link${compact ? ' is-compact' : ''}',
        attributes: {'rel': 'noopener noreferrer'},
        [
          Component.text(link.label),
          svg(
            [
              path(
                [],
                d: 'M7 17 17 7M8 7h9v9',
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
        ],
      );
    }

    return div(classes: 'detail-link is-pending${compact ? ' is-compact' : ''}', [
      span([Component.text(link.label)]),
      span(classes: 'pending-tag', [Component.text(link.note ?? '[LINK]')]),
    ]);
  }
}
