import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/section.dart';
import '../data/site.dart';

class ContactPage extends StatelessComponent {
  const ContactPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page contact-page', [
      pageMeta(
        title: 'Contact Emmanuel Sey',
        description:
            'Work with Emmanuel Sey on Flutter apps, web products, cloud projects, or creative collaborations.',
        path: '/contact',
      ),
      section(
        classes: 'page-hero contact-hero',
        attributes: {'aria-labelledby': 'contact-title'},
        [
          div(classes: 'container contact-hero-grid', [
            div(classes: 'contact-copy', [
              div(classes: 'availability', [
                span([], classes: 'status-dot'),
                Component.text('Available for internships, junior roles & freelance'),
              ]),
              h1(id: 'contact-title', classes: 'page-title', [
                Component.text('Let’s make something '),
                span(classes: 'text-gradient', [Component.text('useful.')]),
              ]),
              p(classes: 'page-lede', [
                Component.text(
                  'Have a role, a product idea, a community project, or a question about how something was built? I read every message. The fastest way to reach me is email.',
                ),
              ]),
              div(classes: 'contact-direct', [
                _contactLink(
                  'Email',
                  email,
                  'mailto:$email',
                  'The best place to start.',
                ),
                _contactLink(
                  'Phone',
                  phone,
                  phoneHref,
                  'Available on request for calls.',
                ),
                _contactLink(
                  'Location',
                  location,
                  null,
                  'GMT · open to remote work.',
                ),
              ]),
              div(classes: 'contact-socials', [
                _social('GitHub', githubUrl),
                _social('LinkedIn', linkedinUrl),
                _social('X / Twitter', xUrl),
              ]),
            ]),
            div(classes: 'contact-form-wrap', [
              div(classes: 'contact-form-card', [
                span(classes: 'card-label', [Component.text('Write to me')]),
                h2([Component.text('Tell me what you are working on.')]),
                p(classes: 'form-note', [
                  Component.text(
                    'This form opens a draft in your email app. Nothing is uploaded to a server.',
                  ),
                ]),
                form(
                  [
                    div(classes: 'form-row', [
                      div(classes: 'field', [
                        label(htmlFor: 'contact-name', [Component.text('Name')]),
                        input(
                          id: 'contact-name',
                          name: 'name',
                          type: InputType.text,
                          classes: 'input',
                          attributes: {
                            'placeholder': 'Your name',
                            'required': '',
                            'autocomplete': 'name',
                          },
                        ),
                      ]),
                      div(classes: 'field', [
                        label(htmlFor: 'contact-email', [Component.text('Email')]),
                        input(
                          id: 'contact-email',
                          name: 'email',
                          type: InputType.email,
                          classes: 'input',
                          attributes: {
                            'placeholder': 'you@example.com',
                            'required': '',
                            'autocomplete': 'email',
                          },
                        ),
                      ]),
                    ]),
                    div(classes: 'field', [
                      label(htmlFor: 'contact-subject', [Component.text('Subject')]),
                      input(
                        id: 'contact-subject',
                        name: 'subject',
                        type: InputType.text,
                        classes: 'input',
                        attributes: {
                          'placeholder': 'A role, a project, or a hello',
                          'required': '',
                        },
                      ),
                    ]),
                    div(classes: 'field', [
                      label(htmlFor: 'contact-message', [Component.text('Message')]),
                      textarea(
                        [],
                        id: 'contact-message',
                        name: 'message',
                        rows: 5,
                        classes: 'textarea',
                        attributes: {
                          'placeholder': 'A little context helps. What are you building, and what do you need?',
                          'required': '',
                        },
                      ),
                    ]),
                    button(
                      [Component.text('Open email draft'), _arrowIcon()],
                      classes: 'btn btn-primary btn-block',
                      attributes: {'type': 'submit'},
                    ),
                    p(
                      classes: 'form-status',
                      attributes: {
                        'role': 'status',
                        'aria-live': 'polite',
                        'data-form-status': '',
                      },
                      [],
                    ),
                  ],
                  classes: 'contact-form',
                  action: 'mailto:$email',
                  attributes: {
                    'data-contact-form': '',
                    'method': 'post',
                    'enctype': 'text/plain',
                  },
                ),
                p(classes: 'form-fallback', [
                  Component.text('Prefer to write directly? '),
                  a(href: 'mailto:$email', [Component.text(email)]),
                ]),
              ]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'Good fit',
        title: 'What I’m open to.',
        description:
            'I am early in my career and intentionally broad. The right opportunity is one where I can contribute and keep learning.',
        children: [
          div(classes: 'open-to-grid', [
            _openTo(
              '01',
              'Internships & junior roles',
              'Mobile, frontend, cloud, or a hybrid role where I can build and learn from people who care about the craft.',
            ),
            _openTo(
              '02',
              'Freelance builds',
              'A Flutter MVP, a small web interface, a design-to-code build, or a focused bug-fixing sprint.',
            ),
            _openTo(
              '03',
              'Open source',
              'Flutter, Dart, developer tooling, and documentation. I am especially interested in projects with a clear first issue.',
            ),
            _openTo(
              '04',
              'Creative collaborations',
              'Flyers, posters, event visuals, and short-form content for community and student projects.',
            ),
          ]),
        ],
      ),
      section(
        classes: 'section contact-note-section',
        attributes: {'aria-labelledby': 'contact-note-title'},
        [
          div(classes: 'container', [
            div(classes: 'contact-note', [
              span(classes: 'quote-mark', [Component.text('“')]),
              h2(id: 'contact-note-title', [
                Component.text('Always keep the faith.'),
              ]),
              p([
                Component.text(
                  'If you are building something useful and need another pair of hands, I would like to hear about it.',
                ),
              ]),
              a(
                href: 'mailto:$email',
                classes: 'btn btn-primary',
                [Component.text('Email Sey'), _arrowIcon()],
              ),
            ]),
          ]),
        ],
      ),
    ]);
  }

  Component _contactLink(String label, String value, String? href, String note) {
    final content = [
      span(classes: 'contact-label', [Component.text(label)]),
      strong([Component.text(value)]),
      span(classes: 'contact-note', [Component.text(note)]),
    ];
    if (href == null) {
      return div(classes: 'contact-direct-item', content);
    }
    return a(href: href, classes: 'contact-direct-item', content);
  }

  Component _social(String label, String href) {
    return a(
      href: href,
      target: Target.blank,
      classes: 'social-chip',
      attributes: {'rel': 'noopener noreferrer'},
      [Component.text(label), Component.text('↗')],
    );
  }

  Component _openTo(String index, String title, String text) {
    return article(
      classes: 'open-to-card',
      attributes: {'data-reveal': ''},
      [
        span(classes: 'open-to-index', [Component.text(index)]),
        h3([Component.text(title)]),
        p([Component.text(text)]),
      ],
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
}
