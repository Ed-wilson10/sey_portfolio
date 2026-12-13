import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/section.dart';
import '../data/site.dart';

class AboutPage extends StatelessComponent {
  const AboutPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page about-page', [
      pageMeta(
        title: 'About Emmanuel Sey — Flutter developer, student & music producer',
        description:
            'Meet Emmanuel “Sey” Ed-wilson — a Flutter and mobile app developer in Accra, final-year computer science student at UCC, AWS Certified Cloud Practitioner, designer, and music producer.',
        path: '/about',
      ),
      section(
        classes: 'page-hero about-hero',
        attributes: {'aria-labelledby': 'about-title'},
        [
          div(classes: 'container page-hero-grid', [
            div(classes: 'page-hero-copy', [
              span(classes: 'eyebrow', [
                span([], classes: 'eyebrow-dot'),
                Component.text('About me'),
              ]),
              h1(id: 'about-title', classes: 'page-title', [
                Component.text('A builder with a soft spot for the '),
                span(classes: 'text-gradient', [Component.text('details.')]),
              ]),
              p(classes: 'page-lede', [
                Component.text(
                  'I’m Emmanuel Ed-wilson Sey Jr. — “Sey” to most people. I’m a Flutter and mobile app developer, a final-year Computer Science student at the University of Cape Coast, and an AWS Certified Cloud Practitioner.',
                ),
              ]),
              div(classes: 'about-tags', [
                span(classes: 'tag', [Component.text('Flutter + Dart')]),
                span(classes: 'tag', [Component.text('Riverpod + GoRouter')]),
                span(classes: 'tag', [Component.text('React + Next.js')]),
                span(classes: 'tag', [Component.text('AWS')]),
                span(classes: 'tag', [Component.text('Design')]),
                span(classes: 'tag', [Component.text('Music')]),
              ]),
            ]),
            div(classes: 'about-portrait-wrap', [
              div(classes: 'about-portrait', [
                img(
                  src: portraitPath,
                  alt: 'Emmanuel Sey pointing at himself in a garden on campus.',
                  width: 810,
                  height: 1080,
                  loading: MediaLoading.eager,
                ),
                div(classes: 'about-portrait-card', [
                  span(classes: 'card-label', [Component.text('Currently')]),
                  strong([Component.text('BSc Computer Science')]),
                  span([Component.text('University of Cape Coast · 2027')]),
                ]),
              ]),
              div(classes: 'about-portrait-note', [
                span([], classes: 'status-dot'),
                Component.text('Cape Coast, Ghana'),
              ]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'The story',
        title: 'From stylesheets to state management.',
        children: [
          div(classes: 'story-grid', [
            div(classes: 'story-lead', [
              p(classes: 'story-drop', [
                Component.text(
                  'My first serious web project started with a blank HTML file and a stubborn curiosity about why things lined up the way they did.',
                ),
              ]),
              div(classes: 'story-quote', [
                span(classes: 'quote-mark', [Component.text('“')]),
                p([
                  Component.text(
                    'I chose Flutter because one codebase could feel considered on every screen. I stayed because Dart made the hard parts feel learnable.',
                  ),
                ]),
              ]),
            ]),
            div(classes: 'story-body', [
              p([
                Component.text(
                  'I began with HTML and CSS, then JavaScript. I liked the immediacy of the browser: change a line, refresh, see the result. Building small interfaces taught me spacing, hierarchy, and the value of restraint.',
                ),
              ]),
              p([
                Component.text(
                  'When it was time to build mobile apps, I tried React Native first. Flutter clicked faster — the widget model matched how I already thought about layout, and one codebase could ship the same experience across devices. I have been building with Flutter and Dart since.',
                ),
              ]),
              p([
                Component.text(
                  'At UCC, I added Java, Python, C++, and the fundamentals behind the frameworks. In 2026, the AmaliTech AWS re/Start programme pulled me into cloud computing. I earned the AWS Certified Cloud Practitioner certification and started thinking differently about deployment, security, and cost.',
                ),
              ]),
              p([
                Component.text(
                  'Now I am going deeper into Flutter architecture — Riverpod, GoRouter, Firebase Auth, and reliable Android release builds — while studying toward AWS Solutions Architect – Associate and exploring practical AI agents and prompt engineering. The thread through all of it is simple: learn the thing properly, then build something useful with it.',
                ),
              ]),
            ]),
          ]),
          div(classes: 'about-mini-grid', [
            _miniCard(
              'Why Flutter',
              'One expressive toolkit, a single codebase, and a UI model that rewards composition. It is the quickest path I have found from an idea to something people can hold.',
              'mobile',
            ),
            _miniCard(
              'How I work',
              'Start with the user’s next action. Make the smallest useful slice. Write down the trade-offs. Test on a real device. Leave the code easier to change than I found it.',
              'compass',
            ),
            _miniCard(
              'What I’m learning',
              'Riverpod and GoRouter at scale, Firebase Auth patterns, AWS architecture for the Associate track, and AI agent workflows that help with research, building, and content.',
              'book',
            ),
          ]),
        ],
      ),
      Section(
        eyebrow: 'What guides me',
        title: 'Four words I try to build by.',
        description: 'Not a manifesto — just the things I notice when the work is going well.',
        children: [
          div(classes: 'values-grid', [
            _value(
              'Faith',
              'Keep going when the first version does not work. Trust the process, then improve it.',
              '01',
            ),
            _value('Craft', 'Care about the last ten percent. The spacing, the empty state, the error message.', '02'),
            _value(
              'Curiosity',
              'Ask why the framework does it that way. Follow the question until it makes sense.',
              '03',
            ),
            _value(
              'Service',
              'Build for real people, with real constraints. Make the result easier to use, not just clever.',
              '04',
            ),
          ]),
        ],
      ),
      Section(
        eyebrow: 'Off the clock',
        title: 'The parts that do not fit in a commit.',
        children: [
          div(classes: 'offclock-grid', [
            div(classes: 'offclock-card', [
              span(classes: 'card-label', [Component.text('Sound')]),
              h3([Component.text('Music production')]),
              p([
                Component.text(
                  'I produce music under Keep The Faith Records. Arrangement, rhythm, and mixing scratch the same itch as a good interface: lots of small decisions that only work when they add up.',
                ),
              ]),
              a(
                href: pageHref('/creative'),
                classes: 'text-link',
                [Component.text('Explore the creative work'), Component.text('↗')],
              ),
            ]),
            div(classes: 'offclock-card', [
              span(classes: 'card-label', [Component.text('Visual')]),
              h3([Component.text('Design & flyers')]),
              p([
                Component.text(
                  'I design flyers and posters for community, funeral, mentorship, and student programmes. It taught me hierarchy, typography, and how to make a message land without a paragraph.',
                ),
              ]),
              a(
                href: pageHref('/creative'),
                classes: 'text-link',
                [Component.text('See design work'), Component.text('↗')],
              ),
            ]),
            div(classes: 'offclock-card offclock-accent', [
              span(classes: 'card-label', [Component.text('Motto')]),
              h3([Component.text('Always keep the faith.')]),
              p([
                Component.text(
                  'A reminder that the work is long, the learning is uneven, and the next good idea is usually one more attempt away.',
                ),
              ]),
            ]),
          ]),
        ],
      ),
      section(
        classes: 'section section-cta',
        attributes: {'aria-labelledby': 'about-cta-title'},
        [
          div(classes: 'container', [
            div(classes: 'cta-panel', [
              div(classes: 'cta-copy', [
                span(classes: 'eyebrow eyebrow-light', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Say hello'),
                ]),
                h2(id: 'about-cta-title', [
                  Component.text('The next chapter is '),
                  span(classes: 'text-gradient-light', [Component.text('open.')]),
                ]),
                p([
                  Component.text(
                    'I’m looking for a team where I can build, learn, and take useful work from idea to shipped.',
                  ),
                ]),
              ]),
              div(classes: 'cta-actions', [
                a(
                  href: pageHref('/contact'),
                  classes: 'btn btn-light',
                  [Component.text('Contact me')],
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

  Component _miniCard(String title, String text, String icon) {
    return article(
      classes: 'mini-card',
      attributes: {'data-reveal': ''},
      [
        span(classes: 'mini-icon', [_icon(icon)]),
        h3([Component.text(title)]),
        p([Component.text(text)]),
      ],
    );
  }

  Component _value(String title, String text, String index) {
    return article(
      classes: 'value-card',
      attributes: {'data-reveal': ''},
      [
        span(classes: 'value-index', [Component.text(index)]),
        h3([Component.text(title)]),
        p([Component.text(text)]),
      ],
    );
  }

  Component _icon(String name) {
    final d = switch (name) {
      'mobile' => 'M8 2h8a2 2 0 0 1 2 2v16a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2Zm2 16h4',
      'compass' => 'M12 22a10 10 0 1 0 0-20 10 10 0 0 0 0 20Zm4-14-2.5 5.5L8 16l2.5-5.5L16 8Z',
      _ => 'M4 5a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V5Zm4 2h8M8 11h8M8 15h5',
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
}
