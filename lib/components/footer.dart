import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/site.dart';
import 'e_logo.dart';

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    return footer(
      classes: 'site-footer',
      [
        div(classes: 'container footer-grid', [
          div(classes: 'footer-brand', [
            a(
              href: './',
              classes: 'brand',
              attributes: {'aria-label': 'Emmanuel Sey — home'},
              [
                span(classes: 'brand-mark', [
                  const ELogo(size: 30, gradientId: 'e-footer'),
                ]),
                span(classes: 'brand-word', [
                  Component.text('Sey'),
                  span(classes: 'brand-dot', [Component.text('.')]),
                ]),
              ],
            ),
            p(classes: 'footer-bio', [
              Component.text(
                'Flutter and mobile app developer, designer, and final-year computer science student in Accra. Building useful things for mobile, the web, and the cloud.',
              ),
            ]),
            p(classes: 'footer-motto', [Component.text('Always keep the faith.')]),
          ]),
          div(classes: 'footer-col', [
            h2([Component.text('Explore')]),
            ul([
              for (final item in navItems)
                li([
                  a(href: pageHref(item.path), [Component.text(item.label)]),
                ]),
            ]),
          ]),
          div(classes: 'footer-col', [
            h2([Component.text('Elsewhere')]),
            ul([
              li([
                a(
                  href: githubUrl,
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  [Component.text('GitHub')],
                ),
              ]),
              li([
                a(
                  href: linkedinUrl,
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  [Component.text('LinkedIn')],
                ),
              ]),
              li([
                a(
                  href: xUrl,
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  [Component.text('X / Twitter')],
                ),
              ]),
              li([
                a(href: 'mailto:$email', [Component.text('Email')]),
              ]),
            ]),
          ]),
          div(classes: 'footer-contact', [
            span(classes: 'eyebrow', [
              span([], classes: 'eyebrow-dot'),
              Component.text('Open to work'),
            ]),
            h2([Component.text('Have a role, a brief, or a wild idea?')]),
            a(
              href: 'mailto:$email',
              classes: 'footer-email',
              [Component.text(email)],
            ),
            p(classes: 'footer-location', [
              Component.text('$location · GMT'),
            ]),
          ]),
        ]),
        div(classes: 'container footer-bottom', [
          p([
            Component.text('© 2026 $fullName All rights reserved.'),
          ]),
          p(classes: 'footer-built', [
            Component.text('Built with Jaspr & Dart.'),
          ]),
          a(
            href: '#top',
            classes: 'back-to-top',
            [Component.text('Back to top ↑')],
          ),
        ]),
      ],
    );
  }
}
