import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/section.dart';
import '../components/skill_card.dart';
import '../data/site.dart';
import '../data/skills.dart';

class SkillsPage extends StatelessComponent {
  const SkillsPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page skills-page', [
      pageMeta(
        title: 'Skills & tools — Emmanuel Sey',
        description:
            'The tools Emmanuel Sey uses to build: Flutter, Dart, Riverpod, GoRouter, Firebase, React, Next.js, Django, AWS, PostgreSQL, and design workflows.',
        path: '/skills',
      ),
      section(
        classes: 'page-hero skills-hero',
        attributes: {'aria-labelledby': 'skills-title'},
        [
          div(classes: 'container', [
            span(classes: 'eyebrow', [
              span([], classes: 'eyebrow-dot'),
              Component.text('Toolkit'),
            ]),
            h1(id: 'skills-title', classes: 'page-title page-title-wide', [
              Component.text('A toolkit built by '),
              span(classes: 'text-gradient', [Component.text('shipping.')]),
            ]),
            p(classes: 'page-lede', [
              Component.text(
                'I learn tools because a project needs them, not because they are new. Here is what I reach for across mobile, state management, web, cloud, and the messy space in between.',
              ),
            ]),
            div(classes: 'page-hero-meta', [
              span(classes: 'tag', [Component.text('Mobile-first')]),
              span(classes: 'tag', [Component.text('State management')]),
              span(classes: 'tag', [Component.text('AWS certified')]),
              span(classes: 'tag', [Component.text('Design-aware')]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'The stack',
        title: 'Six rooms, one workshop.',
        description:
            'No percentage bars — just the tools I have used to make real things, and the ones I am actively learning.',
        children: [
          div(classes: 'skills-grid', [
            for (var i = 0; i < skillGroups.length; i++) SkillCard(group: skillGroups[i], index: i),
          ]),
        ],
      ),
      section(
        classes: 'section toolbelt-section',
        attributes: {'aria-labelledby': 'toolbelt-title'},
        [
          div(classes: 'container', [
            div(classes: 'toolbelt-banner', [
              div([
                span(classes: 'eyebrow eyebrow-light', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('The shortlist'),
                ]),
                h2(id: 'toolbelt-title', [
                  Component.text('The tools that show up most often.'),
                ]),
              ]),
              div(classes: 'toolbelt toolbelt-light', [
                for (final tool in toolbelt) span(classes: 'tool-chip', [Component.text(tool)]),
              ]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'How I work',
        title: 'Principles over preferences.',
        children: [
          div(classes: 'principles-grid', [
            _principle(
              '01',
              'Ship the smallest useful slice.',
              'A working flow beats a beautiful mock-up. I build the next action, test it on a real device, then add the edges.',
            ),
            _principle(
              '02',
              'Make it accessible by default.',
              'Semantic HTML, keyboard-friendly controls, readable contrast, and reduced-motion support are part of the build, not a cleanup pass.',
            ),
            _principle(
              '03',
              'Write the trade-off down.',
              'A short note about why a choice was made saves the next person — including future me — a lot of guessing.',
            ),
            _principle(
              '04',
              'Stay curious about the layer below.',
              'I want to know what the framework is doing, why the query is slow, and how the request actually travels.',
            ),
          ]),
        ],
      ),
      section(
        classes: 'section credentials-section',
        attributes: {'aria-labelledby': 'credentials-title'},
        [
          div(classes: 'container', [
            div(classes: 'credentials-grid', [
              div([
                span(classes: 'eyebrow', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Credentials'),
                ]),
                h2(id: 'credentials-title', [
                  Component.text('Proof, not just practice.'),
                ]),
                p([
                  Component.text(
                    'Certifications and programmes that shaped how I think about cloud, AI, and the craft of learning.',
                  ),
                ]),
                a(
                  href: pageHref('/experience'),
                  classes: 'text-link',
                  [Component.text('See experience & certifications'), Component.text('↗')],
                ),
              ]),
              div(classes: 'credential-list', [
                _credential('AWS', 'Certified Cloud Practitioner (CLF-C02)', 'Amazon Web Services · 2026'),
                _credential('AI', 'Google AI Professional Certificate', 'Google · Coursera · 2026'),
                _credential('AI', 'Google AI Essentials', 'Google · Coursera · 2026'),
                _credential('云', 'HSK Levels 1–3', 'Hanban / Confucius Institute · 2024'),
              ]),
            ]),
          ]),
        ],
      ),
      section(
        classes: 'section section-cta',
        attributes: {'aria-labelledby': 'skills-cta-title'},
        [
          div(classes: 'container', [
            div(classes: 'cta-panel', [
              div(classes: 'cta-copy', [
                span(classes: 'eyebrow eyebrow-light', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Put it to work'),
                ]),
                h2(id: 'skills-cta-title', [
                  Component.text('Have a problem that fits this '),
                  span(classes: 'text-gradient-light', [Component.text('toolkit?')]),
                ]),
                p([
                  Component.text(
                    'I’m open to roles and projects where learning the stack is part of the job.',
                  ),
                ]),
              ]),
              div(classes: 'cta-actions', [
                a(
                  href: pageHref('/contact'),
                  classes: 'btn btn-light',
                  [Component.text('Let’s talk')],
                ),
                a(
                  href: pageHref('/projects'),
                  classes: 'btn btn-outline-light',
                  [Component.text('See the work')],
                ),
              ]),
            ]),
          ]),
        ],
      ),
    ]);
  }

  Component _principle(String index, String title, String text) {
    return article(
      classes: 'principle-card',
      attributes: {'data-reveal': ''},
      [
        span(classes: 'principle-index', [Component.text(index)]),
        h3([Component.text(title)]),
        p([Component.text(text)]),
      ],
    );
  }

  Component _credential(String mark, String title, String meta) {
    return div(classes: 'credential-row', [
      span(classes: 'credential-mark', [Component.text(mark)]),
      div([
        strong([Component.text(title)]),
        span([Component.text(meta)]),
      ]),
    ]);
  }
}
