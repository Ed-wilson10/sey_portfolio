class ProjectLink {
  const ProjectLink(this.label, this.url, {this.note});

  final String label;
  final String? url;

  /// Shown instead of a link, for example "Private" or "[LINK]".
  final String? note;
}

class Project {
  const Project({
    required this.slug,
    required this.title,
    required this.subtitle,
    required this.tagline,
    required this.summary,
    required this.overview,
    required this.year,
    required this.status,
    required this.role,
    required this.categories,
    required this.stack,
    required this.highlights,
    required this.links,
    required this.tone,
    required this.monogram,
    required this.outcome,
    this.featured = false,
  });

  final String slug;
  final String title;
  final String subtitle;
  final String tagline;
  final String summary;
  final String overview;
  final String year;
  final String status;
  final String role;
  final List<String> categories;
  final List<String> stack;
  final List<String> highlights;
  final List<ProjectLink> links;
  final String tone;
  final String monogram;
  final String outcome;
  final bool featured;

  String get categoryLabel => categories.map((category) => _categoryLabels[category] ?? category).join(' · ');
}

const _categoryLabels = <String, String>{
  'mobile': 'Mobile',
  'web': 'Web',
  'desktop': 'Desktop',
  'team': 'Team',
};

const projects = <Project>[
  Project(
    slug: 'sey-less',
    title: 'SeyLess',
    subtitle: 'Flutter e-commerce app',
    tagline: 'A cross-platform storefront built around a calm, fast shopping flow.',
    summary:
        'A Flutter e-commerce app covering product browsing, cart, and checkout, built with Riverpod, GoRouter, and Firebase Auth.',
    overview:
        'SeyLess is my space for learning what a production-minded mobile commerce flow feels like. Product browsing, cart, and checkout sit on a small set of reusable widgets, with Riverpod AsyncNotifier holding state and GoRouter handling navigation. Email and password sign-in runs on Firebase Auth, and navigation is gated on the auth state so the flow stays predictable.',
    year: '2025 — Present',
    status: 'In progress',
    role: 'Design & development',
    categories: ['mobile'],
    stack: ['Flutter', 'Dart', 'Riverpod', 'GoRouter', 'Firebase Auth'],
    highlights: [
      'Product browsing, cart, and checkout flows in one Flutter app',
      'Riverpod AsyncNotifier state with a clean split between UI, state, and data',
      'GoRouter navigation with the route stack gated on auth state',
      'Email and password auth on Firebase Auth with actionable error messages',
      'Built in public as a long-running learning project',
    ],
    links: [
      ProjectLink(
        'GitHub repository',
        'https://github.com/Ed-wilson10/SeyLess',
      ),
      ProjectLink('Store demo', null, note: '[LINK]'),
    ],
    tone: 'blue',
    monogram: 'SL',
    outcome: 'Ongoing build · Riverpod + Firebase Auth',
    featured: true,
  ),
  Project(
    slug: 'shuttle-pass',
    title: 'ShuttlePass',
    subtitle: 'UCC shuttle seat booking',
    tagline: 'Reserve a seat on campus shuttles without the queue.',
    summary:
        'A team-built web app for booking UCC shuttle seats, with seat selection, a waitlist, and Hubtel SMS OTP verification.',
    overview:
        'Students needed a simpler way to plan around campus shuttles. ShuttlePass lets a student choose a route and seat, then confirms the booking with a one-time code. The public app runs on React and Vite with Supabase, and I worked on the responsive booking interface, the SQL schema, the waitlist, and the Hubtel SMS OTP integration.',
    year: '2025',
    status: 'Live',
    role: 'Frontend, data & OTP integration',
    categories: ['web', 'team'],
    stack: ['React', 'Vite', 'Supabase', 'Hubtel SMS OTP', 'Vercel'],
    highlights: [
      'Seat selection, booking, and waitlist for UCC shuttle routes',
      'SQL schema for routes, seats, and bookings in Supabase',
      'Hubtel SMS OTP verification for booking confirmation',
      'Responsive interface for phone and desktop',
      'Built with a student team and deployed on Vercel',
    ],
    links: [
      ProjectLink('Live site', 'https://shuttle-web-51x6.vercel.app/'),
      ProjectLink(
        'GitHub repository',
        'https://github.com/Ed-wilson10/shuttle_web',
      ),
    ],
    tone: 'sky',
    monogram: 'SP',
    outcome: 'Live · Vercel · SMS OTP',
    featured: true,
  ),
  Project(
    slug: 'scholar-pulse',
    title: 'ScholarPulse',
    subtitle: 'Scholarship & opportunity hub',
    tagline: 'One place to find, track, and act on scholarships.',
    summary:
        'A full-stack opportunity platform with filters, deadline tools, saved opportunities, and a retrieval-based assistant.',
    overview:
        'ScholarPulse brings scattered scholarship information into one searchable place. The Next.js frontend talks to a Django REST Framework API and PostgreSQL database. Students can filter by level, funding, and study level, save opportunities, follow deadlines, and work through document checklists. I also built Pulse, an intent-aware assistant that answers from the live opportunity database and refuses off-topic questions.',
    year: '2026',
    status: 'MVP complete',
    role: 'Team of five · frontend, API & product',
    categories: ['web', 'team'],
    stack: [
      'Next.js 15',
      'Django REST Framework',
      'PostgreSQL',
      'JWT',
      'GitHub Actions',
    ],
    highlights: [
      'Opportunity filters, search, and deadline countdowns',
      'Saved opportunities and a personal deadline watchlist',
      'Document checklists, newsletter capture, and an admin portal',
      'Pulse assistant grounded in the live opportunity database',
      '12 backend tests plus CI for API checks and the frontend build',
    ],
    links: [
      ProjectLink('Live demo', null, note: 'Demo on request'),
      ProjectLink(
        'Repository',
        'https://github.com/Ed-wilson10/scholarpulse',
      ),
    ],
    tone: 'deep',
    monogram: 'SP',
    outcome: 'MVP complete · 12 backend tests',
    featured: true,
  ),
  Project(
    slug: 'buildathon-2026',
    title: 'Builders Buildathon 2026',
    subtitle: 'RWX Blast Radius track',
    tagline: 'Smarter CI test selection for sqlglot, built under 48 hours.',
    summary:
        'A Python test-selection and worker-scheduling system that chooses which pytest tests to run for each sqlglot diff.',
    overview:
        'The challenge: given a batch of diffs against sqlglot, output the pytest tests to run and split them across up to eight workers without missing failing tests. I built an offline map of the pinned commit, parsed each patch with AST diffs, selected tests by covered lines and opened files, handled import-time changes and flag reads, then packed the result with LPT scheduling. A stand-in rule ran cheap evidence tests before expensive candidates. On fatal errors, the system selected everything rather than risk a miss.',
    year: '2026',
    status: 'Completed · 438 teams',
    role: 'Solo build within a team event',
    categories: ['team'],
    stack: ['Python', 'pytest', 'AST', 'coverage tracing', 'LPT scheduling'],
    highlights: [
      'Offline test map built from traces of the pinned sqlglot commit',
      'Function, module, class, flag, and fixture-aware test selection',
      'Balanced tests across workers with LPT packing',
      'Best local run: 96.4 simulated seconds against a 94.4 best possible',
      'Improved submission score from 282.4 to 228.6 with zero misses on samples',
    ],
    links: [
      ProjectLink('Submission repository', null, note: '[LINK]'),
      ProjectLink('Write-up', null, note: '[LINK]'),
    ],
    tone: 'orange',
    monogram: 'BR',
    outcome: '48-hour hackathon · 438 teams',
    featured: true,
  ),
  Project(
    slug: 'duke-lms',
    title: 'Duke LMS',
    subtitle: 'Desktop learning management',
    tagline: 'Study progress and time tracking for a university LMS.',
    summary: 'A Java and JavaFX desktop learning management system built with a student team.',
    overview:
        'Duke LMS is a desktop application for managing courses, study material, and progress. I owned the Study Progress and Time Tracking feature: I designed the screen in Stitch, then implemented it in JavaFX on top of SQLite. The work focused on making progress legible at a glance and turning study sessions into useful data.',
    year: '2025',
    status: 'Team project',
    role: 'Study progress & time tracking',
    categories: ['desktop', 'team'],
    stack: ['Java', 'JavaFX', 'SQLite', 'Maven', 'Stitch'],
    highlights: [
      'Study progress dashboard designed in Stitch and built in JavaFX',
      'Time tracking for study sessions and course activity',
      'SQLite persistence for local course and progress data',
      'Packaged as a Windows executable with jpackage',
      'Resolved JavaFX module-path issues for the release build',
    ],
    links: [
      ProjectLink('Source code', null, note: '[LINK]'),
      ProjectLink('Case study', null, note: '[LINK]'),
    ],
    tone: 'indigo',
    monogram: 'DL',
    outcome: 'Desktop app · Java/JavaFX',
  ),
  Project(
    slug: 'hall-hub',
    title: 'HallHub',
    subtitle: 'Hall allocation & timetabling',
    tagline: 'Conflict-aware semester planning for halls and schedules.',
    summary: 'A web app that automates semester timetabling and hall allocation while catching conflicts.',
    overview:
        'HallHub is a team project aimed at the messy parts of semester planning: assigning halls, placing sessions, and noticing when two things want the same space at the same time. The project is still in progress, with the core focus on a clear allocation flow and conflict detection that explains what went wrong.',
    year: '2024 — Present',
    status: 'In progress',
    role: 'Team project',
    categories: ['web', 'team'],
    stack: ['HTML5', 'CSS3', 'JavaScript', 'GitHub'],
    highlights: [
      'Automated hall allocation and semester timetabling',
      'Conflict detection for overlapping sessions and spaces',
      'Secure admin authentication to prevent double-booking',
      'Designed as a collaborative university team project',
      'Ongoing work on the allocation workflow',
    ],
    links: [
      ProjectLink('Repository', null, note: '[LINK]'),
      ProjectLink('Case study', null, note: '[LINK]'),
    ],
    tone: 'mint',
    monogram: 'HH',
    outcome: 'In progress · team build',
  ),
  Project(
    slug: 'flutter-practice',
    title: 'Calculator X Ipsum',
    subtitle: 'Flutter calculator & API fetchers',
    tagline: 'A compact app for keeping Flutter fundamentals sharp.',
    summary:
        'A Flutter app pairing a working calculator with Lorem Ipsum and Bacon Ipsum API fetchers, built with Provider and Navigator 2.0.',
    overview:
        'Calculator X Ipsum combines a calculator with real expression evaluation and two ipsum fetchers in one Flutter app. It is a compact exercise in widgets, Provider state, navigation, async HTTP calls, JSON parsing, and explicit loading and error states. Routing is written by hand with RouterDelegate and RouteInformationParser rather than a routing package, and the calculator covers chained arithmetic, unary operations, and error cases such as division by zero. The Android build ships as an APK, and the web demo runs on Netlify.',
    year: '2025',
    status: 'Shipped',
    role: 'Design & development',
    categories: ['mobile'],
    stack: [
      'Flutter',
      'Dart',
      'Provider',
      'Navigator 2.0',
      'http',
      'math_expressions',
      'google_fonts',
    ],
    highlights: [
      'Chained arithmetic, decimals, and the unary operations √, x², and 1/x',
      'Expression parsing with math_expressions, including divide-by-zero errors',
      'Lorem Ipsum and Bacon Ipsum fetchers with loading, error, and retry states',
      'Provider/ChangeNotifier state and hand-written Navigator 2.0 routing',
      'Shipped as an Android APK with a live web demo on Netlify',
    ],
    links: [
      ProjectLink(
        'GitHub repository',
        'https://github.com/Ed-wilson10/Calculator_X_Ipsum',
      ),
      ProjectLink('Live demo', 'https://calc-lorem-app.netlify.app/'),
      ProjectLink(
        'Android APK',
        'https://github.com/Ed-wilson10/Calculator_X_Ipsum/releases/latest',
      ),
    ],
    tone: 'lavender',
    monogram: 'CX',
    outcome: 'Shipped · Android APK + web demo',
  ),
  Project(
    slug: 'youtube-clone',
    title: 'YouTube Clone',
    subtitle: 'Responsive homepage replica',
    tagline: 'A pixel-minded rebuild of YouTube’s desktop shell.',
    summary: 'A responsive HTML and CSS study of YouTube’s homepage layout, built as a frontend exercise.',
    overview:
        'I rebuilt the YouTube homepage to practice layout systems, responsive grids, and the small details that make a familiar interface feel right. The result is a static clone focused on the shell: header, sidebar, filter row, and a responsive video grid.',
    year: '2024',
    status: 'Live',
    role: 'Design & frontend',
    categories: ['web'],
    stack: ['HTML5', 'CSS3', 'Responsive design'],
    highlights: [
      'Responsive header, sidebar, and video grid',
      'Built with hand-written HTML and CSS',
      'A study in spacing, hierarchy, and layout consistency',
    ],
    links: [
      ProjectLink('Live site', 'https://ed-wilson10.github.io/youtube-clone/'),
      ProjectLink(
        'GitHub repository',
        'https://github.com/Ed-wilson10/youtube-clone',
      ),
    ],
    tone: 'red',
    monogram: 'YT',
    outcome: 'Live · HTML/CSS',
  ),
  Project(
    slug: 'qr-code-component',
    title: 'QR Code Component',
    subtitle: 'Frontend Mentor challenge',
    tagline: 'A small component built with obsessive attention to detail.',
    summary: 'A pixel-accurate, responsive QR code card built from a Frontend Mentor design.',
    overview:
        'This Frontend Mentor challenge was a lesson in doing a small thing well: matching a design, getting the type and spacing right, and keeping the card responsive without adding complexity. It is intentionally small, and still one of my favorite exercises in restraint.',
    year: '2025',
    status: 'Live',
    role: 'Frontend',
    categories: ['web'],
    stack: ['HTML5', 'CSS3', 'Responsive design'],
    highlights: [
      'Pixel-accurate match to the supplied design',
      'Responsive card layout for small and large screens',
      'Semantic HTML and accessible text alternatives',
    ],
    links: [
      ProjectLink(
        'Live site',
        'https://ed-wilson10.github.io/qr-code-component/',
      ),
      ProjectLink(
        'GitHub repository',
        'https://github.com/Ed-wilson10/qr-code-component',
      ),
    ],
    tone: 'teal',
    monogram: 'QR',
    outcome: 'Live · Frontend Mentor',
  ),
];

final featuredProjects = projects.where((project) => project.featured).toList();

Project projectBySlug(String slug) => projects.firstWhere((project) => project.slug == slug);
