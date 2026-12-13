import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/site.dart';

/// A page section with a consistent container, eyebrow, and heading.
class Section extends StatelessComponent {
  const Section({
    this.id,
    this.eyebrow,
    this.title,
    this.description,
    this.action,
    this.classes = '',
    this.children = const [],
    super.key,
  });

  final String? id;
  final String? eyebrow;
  final String? title;
  final String? description;
  final Component? action;
  final String classes;
  final List<Component> children;

  @override
  Component build(BuildContext context) {
    final hasHead = eyebrow != null || title != null || description != null || action != null;

    return section(
      id: id,
      classes: 'section $classes'.trim(),
      [
        div(classes: 'container', [
          if (hasHead)
            div(classes: 'section-head', [
              div(classes: 'section-heading', [
                if (eyebrow != null)
                  span(classes: 'eyebrow', [
                    span([], classes: 'eyebrow-dot'),
                    Component.text(eyebrow!),
                  ]),
                if (title != null) h2(classes: 'section-title', [Component.text(title!)]),
                if (description != null) p(classes: 'section-lede', [Component.text(description!)]),
              ]),
              if (action != null) action!,
            ]),
          ...children,
        ]),
      ],
    );
  }
}

/// Adds a per-page title, description, canonical URL, and Open Graph tags.
///
/// A default `SITE_URL` placeholder is used until the site is deployed.
Component pageMeta({
  required String title,
  required String description,
  required String path,
  String type = 'website',
  bool noindex = false,
}) {
  final canonicalPath = path == '/' ? '/' : (path.endsWith('/') ? path : '$path/');
  final canonical = '$siteUrl$canonicalPath';
  final image = '$siteUrl/$ogImagePath';

  return Document.head(
    title: title,
    meta: {'description': description},
    children: [
      meta(attributes: {'property': 'og:title'}, content: title),
      meta(attributes: {'property': 'og:description'}, content: description),
      meta(attributes: {'property': 'og:type'}, content: type),
      meta(attributes: {'property': 'og:site_name'}, content: siteName),
      meta(attributes: {'property': 'og:image'}, content: image),
      meta(
        attributes: {'property': 'og:image:alt'},
        content: 'Portrait of Emmanuel Sey',
      ),
      meta(attributes: {'property': 'og:image:type'}, content: 'image/jpeg'),
      meta(attributes: {'property': 'og:image:width'}, content: '1200'),
      meta(attributes: {'property': 'og:image:height'}, content: '630'),
      meta(attributes: {'property': 'og:url'}, content: canonical),
      meta(attributes: {'property': 'og:locale'}, content: 'en_GH'),
      meta(attributes: {'name': 'twitter:card'}, content: 'summary_large_image'),
      meta(attributes: {'name': 'twitter:site'}, content: '@edsey_jr'),
      meta(attributes: {'name': 'twitter:creator'}, content: '@edsey_jr'),
      meta(attributes: {'name': 'twitter:title'}, content: title),
      meta(attributes: {'name': 'twitter:description'}, content: description),
      meta(attributes: {'name': 'twitter:image'}, content: image),
      if (noindex) meta(name: 'robots', content: 'noindex, follow'),
      link(rel: 'canonical', href: canonical),
    ],
  );
}
