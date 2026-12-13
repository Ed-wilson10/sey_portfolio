/// The server entrypoint. In `static` mode this runs at build time to
/// pre-render every route.
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'data/site.dart';
import 'main.server.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(
    Document(
      title: 'Emmanuel Sey — Flutter & mobile app developer',
      lang: 'en',
      base: siteBase,
      charset: 'utf-8',
      viewport: 'width=device-width, initial-scale=1',
      meta: {
        'description': siteDescription,
        'author': fullName,
        'theme-color': '#ffffff',
      },
      head: [
        script(
          content: """
(function () {
  var root = document.documentElement;
  root.classList.add('js');
  try {
    var saved = localStorage.getItem('theme');
    var theme = saved === 'dark' || saved === 'light'
      ? saved
      : (window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light');
    root.setAttribute('data-theme', theme);
  } catch (error) {
    root.setAttribute('data-theme', 'light');
  }
})();
""",
        ),
        link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
        link(
          rel: 'preconnect',
          href: 'https://fonts.gstatic.com',
          attributes: {'crossorigin': ''},
        ),
        link(
          rel: 'stylesheet',
          href:
              'https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,400;0,500;0,600;0,700;0,800;1,400&display=swap',
        ),
        link(rel: 'stylesheet', href: 'styles.css'),
        link(
          rel: 'icon',
          href: 'favicon.ico',
          attributes: {'sizes': 'any'},
        ),
        link(rel: 'icon', href: 'favicon.svg', type: 'image/svg+xml'),
        link(
          rel: 'alternate icon',
          href: 'images/favicon-32.png',
          type: 'image/png',
        ),
        link(rel: 'apple-touch-icon', href: 'images/apple-touch-icon.png'),
        meta(attributes: {'name': 'color-scheme', 'content': 'light dark'}),
        script(src: 'js/site.js', defer: true),
      ],
      body: App(),
    ),
  );
}
