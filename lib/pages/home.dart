import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/meet_button.dart';
import '../components/project_card.dart';
import '../components/section.dart';
import '../data/projects.dart';
import '../data/site.dart';
import '../data/skills.dart';

class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page home-page', [
      pageMeta(
        title: 'Emmanuel Sey — Flutter & mobile app developer',
        description: siteDescription,
        path: '/',
      ),
      section(
        classes: 'hero',
        attributes: {'aria-labelledby': 'hero-title'},
        [
          div([], classes: 'hero-orb hero-orb-one'),
          div([], classes: 'hero-orb hero-orb-two'),
          div(classes: 'container hero-grid', [
            div(classes: 'hero-copy', [
              div(classes: 'hero-status', [
                span([], classes: 'status-dot'),
                Component.text('Open to internships, junior roles & freelance'),
              ]),
              h1(id: 'hero-title', classes: 'hero-title', [
                span(classes: 'hero-line', [Component.text('Ideas in.')]),
                span(classes: 'hero-line', [
                  Component.text('Products '),
                  span(classes: 'text-gradient', [Component.text('out.')]),
                ]),
              ]),
              p(classes: 'hero-lede', [
                Component.text(
                  'I’m Sey — a Flutter and mobile app developer in Accra building cross-platform Android apps, web experiences, and cloud-powered products. Final-year computer science student, AWS Certified Cloud Practitioner, and relentless tinkerer.',
                ),
              ]),
              div(classes: 'hero-actions', [
                MeetButton(href: pageHref('/about')),
                a(
                  href: pageHref('/projects'),
                  classes: 'btn btn-ghost',
                  [
                    Component.text('View my work'),
                    _arrowIcon(),
                  ],
                ),
              ]),
              div(classes: 'hero-proof', [
                _stat('09', 'projects shipped'),
                _stat('03', 'industry experiences'),
                _stat('01', 'AWS certification'),
                _stat('438', 'teams at Buildathon'),
              ]),
            ]),
            div(classes: 'hero-visual', [
              div(classes: 'hero-frame', [
                div(classes: 'portrait-card', [
                  img(
                    src: portraitPath,
                    alt: 'Emmanuel Sey smiling and pointing at himself in a campus garden.',
                    width: 810,
                    height: 1080,
                    loading: MediaLoading.eager,
                    attributes: {'fetchpriority': 'high'},
                  ),
                  div([], classes: 'portrait-shade'),
                  div(classes: 'portrait-caption', [
                    span([], classes: 'status-dot'),
                    Component.text('Cape Coast · Ghana'),
                  ]),
                ]),
              ]),
              div(classes: 'float-card float-card-aws', [
                span(classes: 'float-icon', [_checkIcon()]),
                div([
                  span(classes: 'float-label', [Component.text('Certified')]),
                  strong([Component.text('AWS Cloud Practitioner')]),
                ]),
              ]),
              div(classes: 'float-card float-card-flutter', [
                span(classes: 'float-icon float-icon-sky', [_flutterIcon()]),
                div([
                  span(classes: 'float-label', [Component.text('Mobile')]),
                  strong([Component.text('Flutter + Dart')]),
                ]),
              ]),
              div(classes: 'hero-year', [
                strong([Component.text('2027')]),
                span([Component.text('expected graduation')]),
              ]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'What I do',
        title: 'Three lanes, one through-line: useful.',
        description:
            'I like work that sits close to people — an app that saves a queue, a page that answers a question, a tool that makes a team faster.',
        children: [
          div(classes: 'services-grid', [
            _serviceCard(
              number: '01',
              icon: 'mobile',
              title: 'Mobile apps',
              text:
                  'Cross-platform Flutter apps with clear flows, reusable widgets, and state that behaves under pressure.',
              tags: 'Flutter · Dart · Riverpod',
            ),
            _serviceCard(
              number: '02',
              icon: 'web',
              title: 'Web experiences',
              text:
                  'Fast, semantic interfaces with hand-written CSS, React, and Next.js — designed to feel light on real devices.',
              tags: 'React · Next.js · CSS',
            ),
            _serviceCard(
              number: '03',
              icon: 'cloud',
              title: 'Cloud & AI',
              text:
                  'AWS fundamentals, Python tooling, and practical AI workflows that make building and researching faster.',
              tags: 'AWS · Python · AI agents',
            ),
          ]),
        ],
      ),
      Section(
        eyebrow: 'Selected work',
        title: 'Built to be used.',
        description: 'A few projects that show how I think across mobile, web, desktop, and the cloud.',
        action: a(
          href: pageHref('/projects'),
          classes: 'text-link',
          [Component.text('All projects'), _arrowIcon()],
        ),
        children: [
          div(classes: 'work-grid', [
            for (var i = 0; i < featuredProjects.length; i++) ProjectCard(project: featuredProjects[i], index: i),
          ]),
        ],
      ),
      section(
        classes: 'section about-preview-section',
        attributes: {'aria-labelledby': 'about-preview-title'},
        [
          div(classes: 'container', [
            div(classes: 'about-panel', [
              div(classes: 'about-panel-copy', [
                span(classes: 'eyebrow eyebrow-light', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Meet the person behind the build'),
                ]),
                h2(id: 'about-preview-title', [
                  Component.text('Curious by default. '),
                  span([Component.text('Intentional by practice.')]),
                ]),
                p([
                  Component.text(
                    'I started with HTML and CSS, fell for Flutter because one codebase could feel native everywhere, and kept going into cloud and AI. I care about the small details that make a product feel considered.',
                  ),
                ]),
                ul(classes: 'check-list', [
                  li([Component.text('Final-year Computer Science at the University of Cape Coast')]),
                  li([Component.text('AWS Certified Cloud Practitioner · AmaliTech AWS re/Start')]),
                  li([Component.text('Music producer and graphic designer outside the editor')]),
                ]),
                a(
                  href: pageHref('/about'),
                  classes: 'btn btn-light',
                  [Component.text('More about me'), _arrowIcon()],
                ),
              ]),
              div(classes: 'about-panel-side', [
                div(classes: 'quote-card', [
                  span(classes: 'quote-mark', [Component.text('“')]),
                  p([Component.text('Always keep the faith.')]),
                  span(classes: 'quote-caption', [
                    Component.text('The line I keep coming back to.'),
                  ]),
                ]),
                div(classes: 'about-facts', [
                  _fact('Based in', 'Accra, Ghana'),
                  _fact('Studying', 'BSc Computer Science, UCC'),
                  _fact('Languages', 'English · Twi · Mandarin (HSK 3)'),
                ]),
              ]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'Toolkit & now',
        title: 'A stack I keep sharpening.',
        description:
            'The tools change as the work changes. The habit stays the same: learn it properly, then build something with it.',
        children: [
          div(classes: 'home-bottom-grid', [
            div(classes: 'toolbelt-card card', [
              span(classes: 'card-label', [Component.text('The shortlist')]),
              div(classes: 'toolbelt', [
                for (final tool in toolbelt) span(classes: 'tool-chip', [Component.text(tool)]),
              ]),
              a(
                href: pageHref('/skills'),
                classes: 'text-link',
                [Component.text('See the full toolkit'), _arrowIcon()],
              ),
            ]),
            div(classes: 'now-card card', [
              span(classes: 'card-label', [Component.text('Right now')]),
              ul(classes: 'now-list', [
                li([
                  span(classes: 'now-index', [Component.text('01')]),
                  div([
                    strong([Component.text('Building SeyLess')]),
                    p([Component.text('Riverpod, GoRouter, and Firebase Auth in an e-commerce flow.')]),
                  ]),
                ]),
                li([
                  span(classes: 'now-index', [Component.text('02')]),
                  div([
                    strong([Component.text('Studying for AWS Solutions Architect')]),
                    p([Component.text('Building on the Cloud Practitioner foundation.')]),
                  ]),
                ]),
                li([
                  span(classes: 'now-index', [Component.text('03')]),
                  div([
                    strong([Component.text('Learning in public')]),
                    p([Component.text('Open source, short write-ups, and better questions.')]),
                  ]),
                ]),
              ]),
            ]),
          ]),
        ],
      ),
      section(
        classes: 'section section-cta',
        attributes: {'aria-labelledby': 'home-cta-title'},
        [
          div(classes: 'container', [
            div(classes: 'cta-panel', [
              div(classes: 'cta-copy', [
                span(classes: 'eyebrow eyebrow-light', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Next step'),
                ]),
                h2(id: 'home-cta-title', [
                  Component.text('Let’s build something '),
                  span(classes: 'text-gradient-light', [Component.text('useful.')]),
                ]),
                p([
                  Component.text(
                    'I’m open to internships, junior developer roles, freelance builds, and open-source collaboration.',
                  ),
                ]),
              ]),
              div(classes: 'cta-actions', [
                a(
                  href: pageHref('/contact'),
                  classes: 'btn btn-light',
                  [Component.text('Start a conversation'), _arrowIcon()],
                ),
                a(
                  href: cvPath,
                  classes: 'btn btn-outline-light',
                  download: cvFileName,
                  [Component.text('Download CV')],
                ),
              ]),
            ]),
          ]),
        ],
      ),
    ]);
  }

  Component _stat(String value, String label) {
    return div(classes: 'stat', [
      strong([Component.text(value)]),
      span([Component.text(label)]),
    ]);
  }

  Component _serviceCard({
    required String number,
    required String icon,
    required String title,
    required String text,
    required String tags,
  }) {
    return article(
      classes: 'service-card',
      attributes: {'data-reveal': ''},
      [
        div(classes: 'service-head', [
          span(classes: 'service-number', [Component.text(number)]),
          span(classes: 'service-icon', [_serviceIcon(icon)]),
        ]),
        h3([Component.text(title)]),
        p([Component.text(text)]),
        span(classes: 'service-tags', [Component.text(tags)]),
      ],
    );
  }

  Component _fact(String label, String value) {
    return div(classes: 'fact-row', [
      span([Component.text(label)]),
      strong([Component.text(value)]),
    ]);
  }

  Component _serviceIcon(String icon) {
    final d = switch (icon) {
      'mobile' => 'M8 2h8a2 2 0 0 1 2 2v16a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2Zm2 16h4',
      'web' => 'M3 12h18M12 3c2.5 2.6 4 5.7 4 9s-1.5 6.4-4 9c-2.5-2.6-4-5.7-4-9s1.5-6.4 4-9ZM4 8h16M4 16h16',
      _ => 'M7 18a4.5 4.5 0 0 1-.6-9 6 6 0 0 1 11.5 1.5A3.8 3.8 0 0 1 17.5 18H7Z',
    };
    return svg(
      [
        path(
          [],
          d: d,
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
    );
  }

  Component _arrowIcon() {
    return svg(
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
      classes: 'inline-icon',
      attributes: {'aria-hidden': 'true'},
    );
  }

  Component _checkIcon() {
    return svg(
      [
        path(
          [],
          d: 'm5 12 4 4L19 6',
          attributes: {
            'fill': 'none',
            'stroke': 'currentColor',
            'stroke-width': '2',
            'stroke-linecap': 'round',
            'stroke-linejoin': 'round',
          },
        ),
      ],
      viewBox: '0 0 24 24',
      attributes: {'aria-hidden': 'true'},
    );
  }

  Component _flutterIcon() {
    return svg(
      [
        path([], d: 'M6 2h5L4 9l7 7H6L1 9Z', fill: const Color('#54C5F8')),
        path([], d: 'M11 2h5l-7 7-2.5-2.5Z', fill: const Color('#0553B1')),
        path([], d: 'M11 9h5l-7 7-2.5-2.5Z', fill: const Color('#01579B')),
        path([], d: 'M6 16h5l3 3-3 3H6l3-3Z', fill: const Color('#54C5F8')),
      ],
      viewBox: '0 0 18 22',
      attributes: {'aria-hidden': 'true'},
    );
  }
}
