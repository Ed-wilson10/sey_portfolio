import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/site.dart';
import 'e_logo.dart';

class Navbar extends StatelessComponent {
  const Navbar({super.key});

  @override
  Component build(BuildContext context) {
    final current = _currentPath(context);

    return Component.fragment([
      header(
        id: 'site-header',
        classes: 'site-header',
        [
          div(classes: 'container header-inner', [
            a(
              href: './',
              classes: 'brand',
              attributes: {'aria-label': 'Emmanuel Sey — home'},
              [
                span(classes: 'brand-mark', [
                  const ELogo(size: 34, gradientId: 'e-header'),
                ]),
                span(classes: 'brand-word', [
                  Component.text('Sey'),
                  span(classes: 'brand-dot', [Component.text('.')]),
                ]),
              ],
            ),
            nav(
              classes: 'desktop-nav',
              attributes: {'aria-label': 'Primary navigation'},
              [
                for (final item in navItems)
                  a(
                    href: pageHref(item.path),
                    classes: 'nav-link${_isActive(current, item.path) ? ' is-active' : ''}',
                    attributes: _isActive(current, item.path) ? {'aria-current': 'page'} : null,
                    [Component.text(item.label)],
                  ),
              ],
            ),
            div(classes: 'header-actions', [
              button(
                classes: 'theme-toggle',
                attributes: {
                  'type': 'button',
                  'aria-label': 'Switch color theme',
                  'data-theme-toggle': '',
                },
                [
                  svg(
                    [
                      circle([], cx: '12', cy: '12', r: '4', attributes: {'fill': 'currentColor'}),
                      path(
                        [],
                        d: 'M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4',
                        attributes: {
                          'fill': 'none',
                          'stroke': 'currentColor',
                          'stroke-width': '1.7',
                          'stroke-linecap': 'round',
                        },
                      ),
                    ],
                    viewBox: '0 0 24 24',
                    classes: 'theme-icon theme-icon-sun',
                    attributes: {'aria-hidden': 'true'},
                  ),
                  svg(
                    [
                      path(
                        [],
                        d: 'M20.5 14.2A8.4 8.4 0 0 1 9.8 3.5a8.5 8.5 0 1 0 10.7 10.7Z',
                        attributes: {
                          'fill': 'none',
                          'stroke': 'currentColor',
                          'stroke-width': '1.7',
                          'stroke-linejoin': 'round',
                        },
                      ),
                    ],
                    viewBox: '0 0 24 24',
                    classes: 'theme-icon theme-icon-moon',
                    attributes: {'aria-hidden': 'true'},
                  ),
                  span(classes: 'sr-only', [Component.text('Toggle theme')]),
                ],
              ),
              a(
                href: pageHref('/contact'),
                classes: 'btn btn-primary btn-nav',
                [Component.text("Let's talk")],
              ),
              button(
                [
                  span([], classes: 'menu-bar'),
                  span([], classes: 'menu-bar'),
                  span([], classes: 'menu-bar'),
                  span(classes: 'sr-only', [Component.text('Open menu')]),
                ],
                classes: 'menu-toggle',
                attributes: {
                  'type': 'button',
                  'aria-label': 'Open menu',
                  'aria-controls': 'mobile-menu',
                  'aria-expanded': 'false',
                  'data-menu-toggle': '',
                },
              ),
            ]),
          ]),
        ],
      ),
      div(
        id: 'mobile-menu',
        classes: 'mobile-menu',
        attributes: {'aria-hidden': 'true'},
        [
          nav(
            classes: 'mobile-nav',
            attributes: {'aria-label': 'Mobile navigation'},
            [
              for (final item in navItems)
                a(
                  href: pageHref(item.path),
                  classes: 'mobile-link${_isActive(current, item.path) ? ' is-active' : ''}',
                  attributes: _isActive(current, item.path) ? {'aria-current': 'page'} : null,
                  [
                    span(classes: 'mobile-link-label', [Component.text(item.label)]),
                    span(classes: 'mobile-link-arrow', [
                      Component.text('↗'),
                    ]),
                  ],
                ),
            ],
          ),
          div(classes: 'mobile-menu-footer', [
            a(
              href: pageHref('/contact'),
              classes: 'btn btn-primary btn-block',
              [Component.text('Start a conversation')],
            ),
            a(
              href: cvPath,
              classes: 'btn btn-ghost btn-block',
              download: cvFileName,
              [Component.text('Download CV')],
            ),
            a(
              href: 'mailto:$email',
              classes: 'mobile-email',
              [Component.text(email)],
            ),
          ]),
        ],
      ),
    ]);
  }

  String _currentPath(BuildContext context) {
    var path = Uri.tryParse(context.url)?.path ?? '/';
    final cleanBase = siteBase.endsWith('/') ? siteBase.substring(0, siteBase.length - 1) : siteBase;

    if (cleanBase.isNotEmpty && cleanBase != '/') {
      if (path == cleanBase) {
        path = '/';
      } else if (path.startsWith('$cleanBase/')) {
        path = path.substring(cleanBase.length);
      }
    }

    if (path.length > 1 && path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }
    return path.isEmpty ? '/' : path;
  }

  bool _isActive(String current, String target) {
    if (target == '/') return current == '/';
    return current == target || current.endsWith(target) || current.contains('$target/');
  }
}
