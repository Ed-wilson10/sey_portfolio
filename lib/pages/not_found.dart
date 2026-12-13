import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/e_logo.dart';
import '../components/section.dart';
import '../data/site.dart';

class NotFoundPage extends StatelessComponent {
  const NotFoundPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page not-found-page', [
      pageMeta(
        title: 'Page not found — Emmanuel Sey',
        description: 'This page could not be found. Head back to Emmanuel Sey’s portfolio.',
        path: '/404',
        noindex: true,
      ),
      section(
        classes: 'not-found',
        attributes: {'aria-labelledby': 'not-found-title'},
        [
          div(classes: 'container not-found-inner', [
            div(classes: 'not-found-code', [
              span([Component.text('4')]),
              span(classes: 'not-found-logo', [const ELogo(size: 76)]),
              span([Component.text('4')]),
            ]),
            span(classes: 'eyebrow', [
              span([], classes: 'eyebrow-dot'),
              Component.text('Wrong turn'),
            ]),
            h1(id: 'not-found-title', [Component.text('This page went missing.')]),
            p([
              Component.text(
                'The link may be old, the route may have moved, or the page is still being built. The useful stuff is one click away.',
              ),
            ]),
            div(classes: 'not-found-actions', [
              a(
                href: './',
                classes: 'btn btn-primary',
                [Component.text('Back home')],
              ),
              a(
                href: pageHref('/projects'),
                classes: 'btn btn-ghost',
                [Component.text('Browse projects')],
              ),
              a(
                href: pageHref('/contact'),
                classes: 'text-link',
                [Component.text('Report a broken link'), Component.text('↗')],
              ),
            ]),
          ]),
        ],
      ),
    ]);
  }
}
