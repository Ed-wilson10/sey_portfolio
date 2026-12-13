/// Global site constants and small URL helpers.
///
/// `SITE_BASE` is used for deployments in a repository subfolder on GitHub
/// Pages, for example: `--dart-define=SITE_BASE=/sey_portfolio/`.
const siteBase = String.fromEnvironment('SITE_BASE', defaultValue: '/');

/// Public origin of the deployed site. Used for canonical and Open Graph URLs.
///
/// Set it at build time, for example:
/// `--dart-define=SITE_URL=https://example.com`
const siteUrl = String.fromEnvironment('SITE_URL', defaultValue: '[SITE_URL]');

const siteName = 'Emmanuel Sey';
const fullName = 'Emmanuel Ed-wilson Sey Jr.';
const siteRole = 'Flutter & mobile app developer';
const siteDescription =
    'Emmanuel “Sey” Ed-wilson is a Flutter and mobile app developer in Accra, Ghana, building cross-platform Android apps with Dart, plus web and cloud-powered products.';

const email = 'edseyjr@gmail.com';
const phone = '+233 53 574 4322';
const phoneHref = 'tel:+233535744322';
const location = 'Accra, Ghana';

const githubUrl = 'https://github.com/Ed-wilson10';
const linkedinUrl = 'https://www.linkedin.com/in/emmanuel-ed-wilson-sey-jr-b5477b362/';
const xUrl = 'https://x.com/edsey_jr';
const skitsTiktokUrl = 'https://www.tiktok.com/@seyedwilson';
const efootballTiktokUrl = 'https://www.tiktok.com/@sey.efootball';

const portraitPath = 'images/sey-portrait.jpg';
const cvFileName = 'Emmanuel_Sey_CV_Flutter_Mobile_Developer.pdf';
const cvPath = 'documents/$cvFileName';
const ogImagePath = 'images/og-cover.jpg';

typedef NavItem = ({String label, String path});

const navItems = <NavItem>[
  (label: 'Home', path: '/'),
  (label: 'About', path: '/about'),
  (label: 'Projects', path: '/projects'),
  (label: 'Skills', path: '/skills'),
  (label: 'Experience', path: '/experience'),
  (label: 'CV', path: '/cv'),
  (label: 'Leadership', path: '/leadership'),
  (label: 'Creative', path: '/creative'),
  (label: 'Contact', path: '/contact'),
];

/// Turns an app route such as `/about` into a relative link such as `about/`.
///
/// Relative links work both at the domain root and inside a GitHub Pages
/// repository subfolder because the document has a `<base>` element.
String pageHref(String path) {
  if (path == '/' || path.isEmpty) return './';
  final raw = path.startsWith('/') ? path.substring(1) : path;
  final uri = Uri.parse(raw);
  final page = uri.path.endsWith('/') ? uri.path : '${uri.path}/';
  if (uri.hasFragment) return '$page#${uri.fragment}';
  return page;
}
