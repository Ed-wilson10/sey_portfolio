import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/section.dart';
import '../data/site.dart';

class LeadershipPage extends StatelessComponent {
  const LeadershipPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page leadership-page', [
      pageMeta(
        title: 'Leadership & service — Emmanuel Sey',
        description:
            'Leadership and service: LEC Group, Ecobank Ghana, Sankofa Jobs, Career & Investment Summit, and Success Africa.',
        path: '/leadership',
      ),
      section(
        classes: 'page-hero leadership-hero',
        attributes: {'aria-labelledby': 'leadership-title'},
        [
          div(classes: 'container page-hero-grid', [
            div(classes: 'page-hero-copy', [
              span(classes: 'eyebrow', [
                span([], classes: 'eyebrow-dot'),
                Component.text('Leadership & service'),
              ]),
              h1(id: 'leadership-title', classes: 'page-title', [
                Component.text('Leadership is service in '),
                span(classes: 'text-gradient', [Component.text('motion.')]),
              ]),
              p(classes: 'page-lede', [
                Component.text(
                  'I have learned the most when I was helping something bigger than my own task move forward: a student programme, a summit, a community conversation, a team that needed an extra pair of hands.',
                ),
              ]),
              div(classes: 'about-tags', [
                span(classes: 'tag', [Component.text('LEC Group')]),
                span(classes: 'tag', [Component.text('Ecobank Ambassador')]),
                span(classes: 'tag', [Component.text('Sankofa Jobs')]),
                span(classes: 'tag', [Component.text('Youth programmes')]),
              ]),
            ]),
            div(classes: 'leadership-quote-card', [
              span(classes: 'quote-mark', [Component.text('“')]),
              p([Component.text('Show up. Ask what is needed. Leave it better.')]),
              span(classes: 'quote-caption', [
                Component.text('The simplest leadership rule I know.'),
              ]),
              div(classes: 'quote-rings', [
                span([]),
                span([]),
                span([]),
              ]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'Where I serve',
        title: 'Rooms where I have helped.',
        description:
            'A mix of formal ambassador roles, volunteering, and community participation. Each one taught me something about people.',
        children: [
          div(classes: 'leadership-grid', [
            _card(
              number: '01',
              label: 'Volunteer · 2025 — now',
              title: 'LEC Group / Leadership Empowerment Club',
              body:
                  'Supporting leadership, empowerment, and financial-literacy programmes for young people. I help with the practical work behind the scenes: coordination, materials, and making sure the room feels ready.',
              tags: ['Leadership', 'Financial literacy', 'Community'],
            ),
            _card(
              number: '02',
              label: 'Student Ambassador · 2026',
              title: 'Ecobank Ghana',
              body:
                  'Represented the bank at youth engagement activities, including the Ecobank Youth Summit 2026. I connected students with financial-literacy conversations and the bank’s youth programmes.',
              tags: ['Ambassador', 'Finance', 'Youth'],
            ),
            _card(
              number: '03',
              label: 'Participant · 2025 — 2026',
              title: 'Career & Investment Summit',
              body:
                  'Took part in conversations around career planning, personal finance, and investment fundamentals for students and young professionals. The kind of room that makes you rethink your next five years.',
              tags: ['Careers', 'Investment', 'Students'],
            ),
            _card(
              number: '04',
              label: 'Participant · 2025 — 2026',
              title: 'Success Africa',
              body:
                  'A youth-focused leadership and personal-development space built around service, growth, and taking responsibility for the next step. I left with more questions and a longer to-read list.',
              tags: ['Personal development', 'Service', 'Growth'],
            ),
            _card(
              number: '05',
              label: 'Ambassador · 2026',
              title: 'Sankofa Jobs',
              body:
                  'Promoted job opportunities and career resources to Ghanaian students and young professionals, helping more people find the door they were looking for.',
              tags: ['Careers', 'Opportunity', 'Community'],
            ),
            _card(
              number: '06',
              label: 'Participant · 2026',
              title: 'Ecobank Youth Summit',
              body:
                  'Joined the 2026 youth summit as an Ecobank student ambassador. A day of conversations about money, work, and what young Ghanaians are building next.',
              tags: ['Summit', 'Networking', 'Finance'],
            ),
          ]),
        ],
      ),
      section(
        classes: 'section leadership-values-section',
        attributes: {'aria-labelledby': 'leadership-values-title'},
        [
          div(classes: 'container', [
            div(classes: 'leadership-values', [
              div(classes: 'leadership-values-copy', [
                span(classes: 'eyebrow', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('What I take from it'),
                ]),
                h2(id: 'leadership-values-title', [
                  Component.text('The work is mostly '),
                  span(classes: 'text-gradient', [Component.text('listening.')]),
                ]),
                p([
                  Component.text(
                    'Leadership, for me, is not a title. It is noticing what a group needs and doing that thing without waiting to be asked. Sometimes that means speaking. More often it means preparing the room, making the introduction, or staying late to clean up.',
                  ),
                ]),
              ]),
              div(classes: 'values-stack', [
                _valueRow('01', 'Service', 'The result matters more than the credit.'),
                _valueRow('02', 'Presence', 'Show up fully, especially for the unglamorous parts.'),
                _valueRow('03', 'Courage', 'Ask the question everyone is thinking.'),
                _valueRow('04', 'Faith', 'Keep going when the room is quiet.'),
              ]),
            ]),
          ]),
        ],
      ),
      section(
        classes: 'section section-cta',
        attributes: {'aria-labelledby': 'leadership-cta-title'},
        [
          div(classes: 'container', [
            div(classes: 'cta-panel', [
              div(classes: 'cta-copy', [
                span(classes: 'eyebrow eyebrow-light', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Build with people'),
                ]),
                h2(id: 'leadership-cta-title', [
                  Component.text('Good work starts with a '),
                  span(classes: 'text-gradient-light', [Component.text('good room.')]),
                ]),
                p([
                  Component.text(
                    'If you are building a community, a student programme, or a team that needs someone who cares about the details, I’d like to hear about it.',
                  ),
                ]),
              ]),
              div(classes: 'cta-actions', [
                a(
                  href: pageHref('/contact'),
                  classes: 'btn btn-light',
                  [Component.text('Start a conversation')],
                ),
                a(
                  href: pageHref('/creative'),
                  classes: 'btn btn-outline-light',
                  [Component.text('See the creative side')],
                ),
              ]),
            ]),
          ]),
        ],
      ),
    ]);
  }

  Component _card({
    required String number,
    required String label,
    required String title,
    required String body,
    required List<String> tags,
  }) {
    return article(
      classes: 'leadership-card',
      attributes: {'data-reveal': ''},
      [
        div(classes: 'leadership-card-top', [
          span(classes: 'leadership-number', [Component.text(number)]),
          span(classes: 'card-label', [Component.text(label)]),
        ]),
        h3([Component.text(title)]),
        p([Component.text(body)]),
        div(classes: 'timeline-tags', [
          for (final tag in tags) span(classes: 'tag', [Component.text(tag)]),
        ]),
      ],
    );
  }

  Component _valueRow(String number, String title, String text) {
    return div(classes: 'value-row', [
      span(classes: 'value-row-index', [Component.text(number)]),
      div([
        strong([Component.text(title)]),
        span([Component.text(text)]),
      ]),
    ]);
  }
}
