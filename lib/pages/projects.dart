import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/project_card.dart';
import '../components/section.dart';
import '../data/projects.dart';
import '../data/site.dart';

class ProjectsPage extends StatelessComponent {
  const ProjectsPage({super.key});

  @override
  Component build(BuildContext context) {
    const filters = [
      (label: 'All', value: 'all'),
      (label: 'Mobile', value: 'mobile'),
      (label: 'Web', value: 'web'),
      (label: 'Desktop', value: 'desktop'),
      (label: 'Team', value: 'team'),
    ];

    return div(classes: 'page projects-page', [
      pageMeta(
        title: 'Projects — Emmanuel Sey',
        description:
            'Selected work by Emmanuel Sey: SeyLess, ShuttlePass, ScholarPulse, Duke LMS, HallHub, a hackathon CI project, Calculator X Ipsum, and frontend builds.',
        path: '/projects',
      ),
      section(
        classes: 'page-hero projects-hero',
        attributes: {'aria-labelledby': 'projects-title'},
        [
          div(classes: 'container', [
            span(classes: 'eyebrow', [
              span([], classes: 'eyebrow-dot'),
              Component.text('Selected work'),
            ]),
            h1(id: 'projects-title', classes: 'page-title page-title-wide', [
              Component.text('Things I have built, broken, and '),
              span(classes: 'text-gradient', [Component.text('rebuilt.')]),
            ]),
            p(classes: 'page-lede', [
              Component.text(
                'Nine projects across mobile, web, desktop, and the cloud. Some are live, some are prototypes, and some are still becoming. All of them taught me something.',
              ),
            ]),
            div(classes: 'page-hero-meta', [
              span(classes: 'tag', [Component.text('09 projects')]),
              span(classes: 'tag', [Component.text('2024 — 2026')]),
              span(classes: 'tag', [Component.text('Flutter · React · Java · Python')]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'The archive',
        title: 'Pick a lane.',
        description: 'Filter by platform or team work. Every card opens a fuller case study.',
        children: [
          div(
            classes: 'filter-bar',
            attributes: {'role': 'group', 'aria-label': 'Filter projects'},
            [
              for (final filter in filters)
                button(
                  [
                    Component.text(filter.label),
                    span(classes: 'filter-count', [
                      Component.text(
                        filter.value == 'all'
                            ? projects.length.toString().padLeft(2, '0')
                            : _count(filter.value).toString().padLeft(2, '0'),
                      ),
                    ]),
                  ],
                  classes: 'filter-btn${filter.value == 'all' ? ' is-active' : ''}',
                  attributes: {
                    'type': 'button',
                    'data-filter': filter.value,
                    'aria-pressed': filter.value == 'all' ? 'true' : 'false',
                  },
                ),
            ],
          ),
          div(classes: 'filter-row', [
            p(
              classes: 'filter-status',
              attributes: {'aria-live': 'polite', 'data-project-count': ''},
              [Component.text('Showing all ${projects.length} projects')],
            ),
            a(
              href: pageHref('/contact'),
              classes: 'text-link',
              [Component.text('Have a project in mind?'), Component.text('↗')],
            ),
          ]),
          div(classes: 'work-grid projects-grid', [
            for (var i = 0; i < projects.length; i++) ProjectCard(project: projects[i], index: i),
          ]),
          div(classes: 'projects-note', [
            span(classes: 'note-icon', [Component.text('i')]),
            p([
              Component.text(
                'Some repositories are private or still in progress. Where a public link is not available, the detail page marks it as a placeholder.',
              ),
            ]),
          ]),
        ],
      ),
      section(
        classes: 'section section-cta',
        attributes: {'aria-labelledby': 'projects-cta-title'},
        [
          div(classes: 'container', [
            div(classes: 'cta-panel', [
              div(classes: 'cta-copy', [
                span(classes: 'eyebrow eyebrow-light', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Your turn'),
                ]),
                h2(id: 'projects-cta-title', [
                  Component.text('What should we build '),
                  span(classes: 'text-gradient-light', [Component.text('next?')]),
                ]),
                p([
                  Component.text(
                    'A mobile MVP, a web interface, a small tool that saves a team hours — I’m interested.',
                  ),
                ]),
              ]),
              div(classes: 'cta-actions', [
                a(
                  href: pageHref('/contact'),
                  classes: 'btn btn-light',
                  [Component.text('Tell me about it')],
                ),
              ]),
            ]),
          ]),
        ],
      ),
    ]);
  }

  int _count(String category) => projects.where((project) => project.categories.contains(category)).length;
}
