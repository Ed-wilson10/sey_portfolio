import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/section.dart';
import '../components/timeline_item.dart';
import '../data/site.dart';

class _Role {
  const _Role({
    required this.period,
    required this.title,
    required this.org,
    required this.location,
    required this.description,
    required this.bullets,
    required this.tags,
    this.current = false,
  });

  final String period;
  final String title;
  final String org;
  final String location;
  final String description;
  final List<String> bullets;
  final List<String> tags;
  final bool current;
}

const _roles = <_Role>[
  _Role(
    period: '2026 — now',
    title: 'Mobile App Development Intern',
    org: 'GIT PLUS Limited',
    location: 'Accra Digital Centre',
    description:
        'Building cross-platform Android apps in Flutter and Dart, from interface work through release builds.',
    bullets: [
      'Build cross-platform Android apps in Flutter and Dart, from UI implementation to release builds.',
      'Implement responsive layouts, reusable widgets, and Provider state management; test and debug Android builds.',
      'Shipped the Calculator X Ipsum practice apps before starting work on the SeyLess e-commerce app.',
    ],
    tags: ['Flutter', 'Dart', 'Provider', 'Android'],
    current: true,
  ),
  _Role(
    period: '2026',
    title: 'Cloud Computing Trainee',
    org: 'AmaliTech · AWS re/Start',
    location: 'Accra / Remote',
    description:
        'Completed a competitive AWS re/Start programme with instructor-led sessions, hands-on labs, and cloud projects.',
    bullets: [
      'Completed a 12-week programme covering cloud concepts, Linux, networking, security, and core AWS services.',
      'Built hands-on labs with IAM, EC2, S3, and VPC.',
      'Passed the AWS Certified Cloud Practitioner (CLF-C02) exam.',
    ],
    tags: ['AWS', 'Linux', 'Networking', 'Security'],
  ),
  _Role(
    period: 'Mar — Apr 2025',
    title: 'Intern, Treasury Bill Department',
    org: 'Ecobank Ghana PLC',
    location: 'Accra',
    description: 'Supported the Treasury Bill team with client records and day-to-day portal operations.',
    bullets: [
      'Created and updated Central Securities Depository (CSD) IDs for clients purchasing treasury bills.',
      'Maintained client records in Excel and operated Ecobank and CSD portals, ensuring data accuracy.',
      'Learned how accuracy and documentation keep financial operations moving.',
    ],
    tags: ['Finance', 'Excel', 'Operations'],
  ),
  _Role(
    period: '2026',
    title: 'Intern',
    org: 'TrotroLive',
    location: 'Accra',
    description: 'Contributed to an Accra-based urban transit information platform.',
    bullets: [
      'Contributed to a team building better information for urban transit users.',
      'Learned how product decisions change in a fast-moving local context.',
    ],
    tags: ['Transit', 'Product', 'Teamwork'],
  ),
  _Role(
    period: '2026',
    title: 'Student Ambassador',
    org: 'Ecobank Ghana',
    location: 'Ghana',
    description: 'Represented the bank at youth engagement activities, including the Ecobank Youth Summit 2026.',
    bullets: [
      'Connected students with the bank’s youth programmes and financial-literacy conversations.',
      'Participated in the Ecobank Youth Summit 2026.',
    ],
    tags: ['Ambassador', 'Community', 'Finance'],
  ),
  _Role(
    period: '2026',
    title: 'Ambassador',
    org: 'Sankofa Jobs',
    location: 'Ghana',
    description: 'Promoted job opportunities and career resources to Ghanaian students and young professionals.',
    bullets: [
      'Shared opportunities with student and early-career networks.',
      'Supported conversations around career readiness and access.',
    ],
    tags: ['Community', 'Careers'],
  ),
  _Role(
    period: '2025 — now',
    title: 'Volunteer',
    org: 'LEC Group / Leadership Empowerment Club',
    location: 'Ghana',
    description: 'Supporting leadership, empowerment, and financial-literacy programmes for young people.',
    bullets: [
      'Help with programmes built around leadership, service, and personal development.',
      'Designed community flyers and posters for programme events.',
    ],
    tags: ['Leadership', 'Service', 'Facilitation'],
    current: true,
  ),
  _Role(
    period: '2025 — now',
    title: 'Freelance Graphic Designer',
    org: 'Community & independent projects',
    location: 'Remote',
    description: 'Designing flyers and posters for community, funeral, mentorship, and student programmes.',
    bullets: [
      'Create event flyers, posters, and social graphics with Google Stitch and design tools.',
      'Designed for a thrift clothing business, including flyers and background removal.',
      'Balance type, hierarchy, and a clear message for small budgets and fast turnarounds.',
    ],
    tags: ['Graphic design', 'Stitch', 'Branding'],
    current: true,
  ),
];

class ExperiencePage extends StatelessComponent {
  const ExperiencePage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page experience-page', [
      pageMeta(
        title: 'Experience & CV — Emmanuel Sey',
        description:
            'Emmanuel Sey’s Flutter internship at GIT PLUS Limited, AWS training with AmaliTech, and Ecobank Ghana experience — plus education, certifications, and a downloadable CV.',
        path: '/experience',
      ),
      section(
        classes: 'page-hero experience-hero',
        attributes: {'aria-labelledby': 'experience-title'},
        [
          div(classes: 'container page-hero-grid experience-hero-grid', [
            div(classes: 'page-hero-copy', [
              span(classes: 'eyebrow', [
                span([], classes: 'eyebrow-dot'),
                Component.text('Experience'),
              ]),
              h1(id: 'experience-title', classes: 'page-title', [
                Component.text('Learning by doing, then doing it '),
                span(classes: 'text-gradient', [Component.text('better.')]),
              ]),
              p(classes: 'page-lede', [
                Component.text(
                  'Internships, cloud training, freelance design, and student leadership. The common thread: show up, ask good questions, and leave the work more useful than I found it.',
                ),
              ]),
              div(classes: 'page-hero-meta', [
                span(classes: 'tag', [Component.text('AWS re/Start')]),
                span(classes: 'tag', [Component.text('Flutter intern')]),
                span(classes: 'tag', [Component.text('Ecobank alum')]),
                span(classes: 'tag', [Component.text('UCC 2027')]),
              ]),
            ]),
            div(classes: 'cv-spotlight', [
              span(classes: 'card-label', [Component.text('On paper')]),
              h2([Component.text('The full CV, ready for the shortlist.')]),
              p([
                Component.text(
                  'Education, experience, certifications, and selected projects in one PDF.',
                ),
              ]),
              div(classes: 'cv-spotlight-actions', [
                a(
                  href: cvPath,
                  classes: 'btn btn-primary',
                  download: cvFileName,
                  [Component.text('Download CV')],
                ),
                a(
                  href: pageHref('/cv'),
                  classes: 'btn btn-ghost',
                  [Component.text('View online')],
                ),
              ]),
              span(classes: 'cv-updated', [
                Component.text('PDF updated December 2026'),
              ]),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'Work & programmes',
        title: 'Where I have spent my time.',
        description:
            'A mix of professional internships, structured training, community work, and independent practice.',
        children: [
          div(classes: 'timeline', [
            for (var i = 0; i < _roles.length; i++)
              TimelineItem(
                period: _roles[i].period,
                title: _roles[i].title,
                org: _roles[i].org,
                location: _roles[i].location,
                description: _roles[i].description,
                bullets: _roles[i].bullets,
                tags: _roles[i].tags,
                current: _roles[i].current,
                index: i,
              ),
          ]),
        ],
      ),
      section(
        classes: 'section education-section',
        attributes: {'aria-labelledby': 'education-title'},
        [
          div(classes: 'container', [
            div(classes: 'section-head', [
              div(classes: 'section-heading', [
                span(classes: 'eyebrow', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Education'),
                ]),
                h2(id: 'education-title', classes: 'section-title', [
                  Component.text('The foundations.'),
                ]),
                p(classes: 'section-lede', [
                  Component.text(
                    'Computer science fundamentals, languages, and the awards that came with showing up consistently.',
                  ),
                ]),
              ]),
            ]),
            div(classes: 'education-grid', [
              _educationCard(
                period: '2023 — expected 2027',
                title: 'BSc Computer Science',
                school: 'University of Cape Coast',
                location: 'Cape Coast, Ghana',
                notes: [
                  'Relevant coursework: Data Structures & Algorithms, Web Technologies, Software Engineering, Databases',
                  'Brilliant Chinese Student Award (2024)',
                  'Ambassador of China to Ghana Commendation (2024)',
                  'HSK Levels 1–3 (Mandarin Chinese)',
                ],
              ),
              _educationCard(
                period: '2023',
                title: 'WASSCE — General Science',
                school: 'Abuakwa State College',
                location: 'Ghana',
                notes: [
                  'General science foundation',
                  'Completed secondary education',
                ],
              ),
            ]),
          ]),
        ],
      ),
      Section(
        eyebrow: 'Certifications',
        title: 'The receipts.',
        description: 'Certifications and programmes that shaped how I work with cloud, AI, and people.',
        children: [
          div(classes: 'cert-grid', [
            _certCard(
              mark: 'AWS',
              title: 'AWS Certified Cloud Practitioner',
              issuer: 'Amazon Web Services',
              year: '2026',
              note: 'Cloud concepts, security and compliance, technology, billing and pricing.',
            ),
            _certCard(
              mark: 'AWS',
              title: 'AWS re/Start Cloud Computing Programme',
              issuer: 'AmaliTech & AWS',
              year: '2026',
              note: 'Competitive 12–13 week programme with instructor-led labs and real-world projects.',
            ),
            _certCard(
              mark: 'AI',
              title: 'Google AI Professional Certificate',
              issuer: 'Google · Coursera',
              year: '2026',
              note: 'Eight courses across AI fundamentals, research, creation, analysis, app building, and deployment.',
            ),
            _certCard(
              mark: 'AI',
              title: 'Google AI Essentials',
              issuer: 'Google · Coursera',
              year: '2026',
              note: 'Prompting, productivity, responsible AI, and staying ahead of the curve.',
            ),
            _certCard(
              mark: 'HSK',
              title: 'HSK Levels 1–3 — Mandarin Chinese',
              issuer: 'Hanban / Confucius Institute',
              year: '2024',
              note: 'Intermediate Mandarin, alongside English and Twi.',
            ),
            _certCard(
              mark: 'WLS',
              title: 'Work and Life Skills',
              issuer: 'Diaspora African Forum',
              year: '2026',
              note: 'Youth empowerment training focused on practical life and workplace skills.',
            ),
          ]),
        ],
      ),
      section(
        classes: 'section section-cta',
        attributes: {'aria-labelledby': 'experience-cta-title'},
        [
          div(classes: 'container', [
            div(classes: 'cta-panel', [
              div(classes: 'cta-copy', [
                span(classes: 'eyebrow eyebrow-light', [
                  span([], classes: 'eyebrow-dot'),
                  Component.text('Hiring?'),
                ]),
                h2(id: 'experience-cta-title', [
                  Component.text('I’d like to keep '),
                  span(classes: 'text-gradient-light', [Component.text('learning.')]),
                ]),
                p([
                  Component.text(
                    'I’m looking for a team that values curiosity, craft, and the willingness to do the unglamorous parts well.',
                  ),
                ]),
              ]),
              div(classes: 'cta-actions', [
                a(
                  href: pageHref('/contact'),
                  classes: 'btn btn-light',
                  [Component.text('Get in touch')],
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

  Component _educationCard({
    required String period,
    required String title,
    required String school,
    required String location,
    required List<String> notes,
  }) {
    return article(
      classes: 'education-card',
      attributes: {'data-reveal': ''},
      [
        span(classes: 'card-label', [Component.text(period)]),
        h3([Component.text(title)]),
        p(classes: 'education-school', [
          Component.text(school),
          span([Component.text(' · $location')]),
        ]),
        ul(classes: 'check-list check-list-dark', [
          for (final note in notes) li([Component.text(note)]),
        ]),
      ],
    );
  }

  Component _certCard({
    required String mark,
    required String title,
    required String issuer,
    required String year,
    required String note,
  }) {
    return article(
      classes: 'cert-card',
      attributes: {'data-reveal': ''},
      [
        div(classes: 'cert-top', [
          span(classes: 'cert-mark', [Component.text(mark)]),
          span(classes: 'cert-year', [Component.text(year)]),
        ]),
        h3([Component.text(title)]),
        span(classes: 'cert-issuer', [Component.text(issuer)]),
        p([Component.text(note)]),
      ],
    );
  }
}

class CvPage extends StatelessComponent {
  const CvPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page cv-page', [
      pageMeta(
        title: 'CV — Emmanuel Ed-wilson Sey Jr.',
        description:
            'The CV of Emmanuel Ed-wilson Sey Jr. — Flutter and mobile app developer, AWS Certified Cloud Practitioner, and final-year computer science student in Accra.',
        path: '/cv',
      ),
      section(classes: 'cv-page-head', [
        div(classes: 'container cv-toolbar', [
          div([
            a(
              href: pageHref('/experience'),
              classes: 'back-link',
              [Component.text('← Experience')],
            ),
            span(classes: 'eyebrow', [
              span([], classes: 'eyebrow-dot'),
              Component.text('Curriculum vitae'),
            ]),
          ]),
          div(classes: 'cv-toolbar-actions', [
            button(
              [Component.text('Print')],
              classes: 'btn btn-ghost btn-sm',
              attributes: {'type': 'button', 'data-print': ''},
            ),
            a(
              href: cvPath,
              classes: 'btn btn-primary btn-sm',
              download: cvFileName,
              [Component.text('Download PDF')],
            ),
          ]),
        ]),
      ]),
      section(classes: 'section cv-section', [
        div(classes: 'container', [
          article(classes: 'cv-paper', [
            header(classes: 'cv-header', [
              div(classes: 'cv-name-block', [
                h1([Component.text(fullName)]),
                p([
                  Component.text(
                    'Flutter & Mobile App Developer  |  Dart  |  Android',
                  ),
                ]),
              ]),
              div(classes: 'cv-contact', [
                a(href: 'mailto:$email', [Component.text(email)]),
                span([Component.text('·')]),
                a(href: phoneHref, [Component.text(phone)]),
                span([Component.text('·')]),
                span([Component.text(location)]),
                span([Component.text('·')]),
                a(
                  href: githubUrl,
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  [Component.text('GitHub')],
                ),
                span([Component.text('·')]),
                a(
                  href: linkedinUrl,
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  [Component.text('LinkedIn')],
                ),
                span([Component.text('·')]),
                a(
                  href: xUrl,
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  [Component.text('X: @edsey_jr')],
                ),
              ]),
            ]),
            div(classes: 'cv-body', [
              _cvSection('Profile', [
                p([
                  Component.text(
                    'Computer Science student at the University of Cape Coast (expected 2027) and Flutter mobile developer with hands-on internship experience at GIT PLUS Limited, building cross-platform Android apps in Flutter and Dart. I work with Provider/ChangeNotifier state management, Navigator 2.0 routing, reusable widget libraries, and REST API integration, with a focus on responsive layouts, clean architecture, and reliable release builds. Currently building SeyLess, an e-commerce app, after shipping the Calculator X Ipsum practice apps. Seeking a Flutter / mobile engineering role where I can own features end to end.',
                  ),
                ]),
              ]),
              _cvSection('Experience', [
                _cvRole(
                  'Mobile App Development Intern',
                  'GIT PLUS Limited · Accra, Ghana',
                  '2026 — present',
                  [
                    'Build cross-platform Android apps in Flutter and Dart at the Accra Digital Centre, from UI implementation to release builds.',
                    'Implement responsive layouts, reusable widgets, and Provider state management; test and debug Android builds.',
                    'Shipped the Calculator X Ipsum practice apps (calculator plus API fetchers) before starting work on the SeyLess e-commerce app.',
                  ],
                ),
                _cvRole(
                  'Cloud Computing Trainee',
                  'AmaliTech · AWS re/Start · Accra, Ghana',
                  '2026',
                  [
                    'Completed a competitive 12-week programme covering cloud concepts, Linux, networking, security, and core AWS services.',
                    'Built hands-on labs with IAM, EC2, S3, and VPC; passed the AWS Certified Cloud Practitioner (CLF-C02) exam.',
                  ],
                ),
                _cvRole(
                  'Intern, Treasury Bill Department',
                  'Ecobank Ghana PLC · Accra, Ghana',
                  'Mar — Apr 2025',
                  [
                    'Created and updated Central Securities Depository (CSD) IDs for clients purchasing treasury bills.',
                    'Maintained client records in Excel and operated Ecobank and CSD portals, ensuring data accuracy.',
                  ],
                ),
              ]),
              _cvSection('Projects', [
                _cvProject(
                  'SeyLess — E-commerce mobile app',
                  'Flutter, Dart, Riverpod (AsyncNotifier), GoRouter, Firebase Auth · 2025 — present',
                  [
                    'Building a cross-platform e-commerce app covering product browsing, cart, and checkout flows.',
                    'Applying Riverpod AsyncNotifier state management and GoRouter navigation with a clean separation of UI, state, and data.',
                    'Built email and password authentication on Firebase Auth, mapping error codes to messages a user can act on, and gated navigation on auth state.',
                    'Repository: github.com/Ed-wilson10/SeyLess',
                  ],
                ),
                _cvProject(
                  'Calculator X Ipsum — Flutter practice apps',
                  'Flutter, Dart, Provider, Navigator 2.0, http, math_expressions · 2025',
                  [
                    'Built a calculator with real expression evaluation plus Lorem Ipsum and Bacon Ipsum API fetchers in one Flutter app.',
                    'Structured the codebase with Provider/ChangeNotifier state and Navigator 2.0 routes (/, /lorem, /bacon).',
                    'Implemented HTTP calls, JSON parsing, and loading/error states; applied custom typography with google_fonts.',
                    'Live demo: calc-lorem-app.netlify.app · Android APK on GitHub releases.',
                  ],
                ),
                _cvProject(
                  'ScholarPulse — Final-year project',
                  'Next.js 15, Django REST Framework, PostgreSQL, JWT · 2026',
                  [
                    'Built a full-stack scholarship hub with filters, JWT auth, saved opportunities, deadline watchlist, and admin portal.',
                    'Added “Pulse”, a retrieval-based chatbot, GitHub Actions CI, and 12 backend tests.',
                    'Repository: github.com/Ed-wilson10/scholarpulse',
                  ],
                ),
                _cvProject(
                  'Shuttle Seat Booking System',
                  'React, Vite, Supabase, Hubtel SMS OTP, Vercel · 2025',
                  [
                    'Built a UCC shuttle booking web app with a team: responsive React front end, SQL schema, seat booking, and waitlist.',
                    'Integrated Hubtel SMS OTP for authentication and handled the Vercel deployment.',
                    'Live: shuttle-web-51x6.vercel.app · Repository: github.com/Ed-wilson10/shuttle_web',
                  ],
                ),
                _cvProject(
                  'Duke LMS — Learning management system',
                  'Java, JavaFX, SQLite, Maven, Google Stitch · 2025',
                  [
                    'Co-developed a desktop LMS in Java and JavaFX; owned the Study Progress and Time Tracking feature and its Stitch-designed UI.',
                    'Packaged the app as a Windows executable via jpackage and resolved JavaFX module-path issues.',
                  ],
                ),
                _cvProject(
                  'HallHub — Timetable & hall allocation',
                  'HTML, CSS, JavaScript, GitHub · 2024 — present',
                  [
                    'Collaboratively building a web app that automates semester timetabling and hall allocation with conflict detection.',
                    'Implemented secure admin authentication to prevent double-booking.',
                  ],
                ),
                _cvProject(
                  'Additional projects',
                  'Python, HTML, CSS · 2024 — 2026',
                  [
                    'RWX Blast Radius (Nov 2026): built a test-selection scheduler for a 438-team hackathon, cutting simulated CI time to 96.4s with zero missed failures.',
                    'YouTube Clone and QR Code Component: responsive HTML/CSS builds with live demos online.',
                  ],
                ),
              ]),
              _cvSection('Education', [
                _cvRole(
                  'BSc Computer Science',
                  'University of Cape Coast · Ghana',
                  '2023 — expected 2027',
                  [
                    'Relevant coursework: Data Structures & Algorithms, Web Technologies, Software Engineering, Databases.',
                    'Brilliant Chinese Student Award (UCC, 2024); Commendation from the Ambassador of China to Ghana (2024).',
                  ],
                ),
                _cvRole(
                  'WASSCE — General Science',
                  'Abuakwa State College · Ghana',
                  '2023',
                  const [],
                ),
              ]),
              _cvSection('Certifications', [
                ul(classes: 'cv-list', [
                  li([Component.text('AWS Certified Cloud Practitioner (CLF-C02) — Amazon Web Services · 2026')]),
                  li([Component.text('AWS re/Start Cloud Computing Programme — AmaliTech & AWS · 2026')]),
                  li([Component.text('Google AI Professional Certificate — Google / Coursera · Oct 2026')]),
                  li([Component.text('Google AI Essentials — Google / Coursera · Oct 2026')]),
                  li([
                    Component.text(
                      'Work and Life Skills Training — Diaspora African Forum Youth Empowerment Training Center · 9 Apr 2026',
                    ),
                  ]),
                  li([Component.text('HSK Levels 1–3 (Mandarin Chinese) — Hanban / Confucius Institute · 2024')]),
                ]),
              ]),
              _cvSection('Additional experience', [
                ul(classes: 'cv-list', [
                  li([
                    Component.text(
                      'Intern — TrotroLive (2026): contributed to an Accra-based urban transit information platform.',
                    ),
                  ]),
                  li([
                    Component.text(
                      'Ambassador — Ecobank Ghana & Sankofa Jobs (2026): represented both organisations at youth engagement and career events, including the Ecobank Youth Summit.',
                    ),
                  ]),
                  li([
                    Component.text(
                      'Volunteer — LEC Group (2025 — present): supported leadership and financial-literacy programmes and designed community flyers and posters.',
                    ),
                  ]),
                ]),
              ]),
              _cvSection('Skills & tools', [
                p(classes: 'cv-skill-line', [
                  strong([Component.text('Mobile: ')]),
                  Component.text(
                    'Flutter, Dart, Material Design, responsive and adaptive layouts, reusable widgets, Android builds, APK packaging, debugging.',
                  ),
                ]),
                p(classes: 'cv-skill-line', [
                  strong([Component.text('State & architecture: ')]),
                  Component.text(
                    'Provider/ChangeNotifier, Riverpod (AsyncNotifier), Navigator 2.0 routing, GoRouter, widget composition, clean architecture, app lifecycle.',
                  ),
                ]),
                p(classes: 'cv-skill-line', [
                  strong([Component.text('APIs & data: ')]),
                  Component.text(
                    'REST APIs, JSON, http, asynchronous Dart (Futures, async/await), loading and error states, Firebase Auth, SQLite, Supabase, PostgreSQL.',
                  ),
                ]),
                p(classes: 'cv-skill-line', [
                  strong([Component.text('Tools & DevOps: ')]),
                  Component.text('Git, GitHub, GitHub Actions, VS Code workflows, Vercel, Maven, pytest.'),
                ]),
                p(classes: 'cv-skill-line', [
                  strong([Component.text('Web & backend: ')]),
                  Component.text(
                    'React, Next.js, Django REST Framework, JWT, Python, JavaScript, TypeScript, HTML5, CSS3.',
                  ),
                ]),
                p(classes: 'cv-skill-line', [
                  strong([Component.text('Design: ')]),
                  Component.text(
                    'Google Stitch, Canva; mobile UI layouts, flyers, posters, and responsive web design.',
                  ),
                ]),
                p(classes: 'cv-skill-line', [
                  strong([Component.text('Languages spoken: ')]),
                  Component.text('English (fluent), Mandarin Chinese (HSK 1–3, intermediate), Twi (native).'),
                ]),
              ]),
              _cvSection('Availability', [
                p([
                  Component.text(
                    'Based in Accra, Ghana; open to remote and on-site Flutter / mobile engineering internships and junior roles. Available for full-time work from 2027 and part-time or freelance work now.',
                  ),
                ]),
              ]),
            ]),
            footer(classes: 'cv-footnote', [
              div(classes: 'cv-footnote-actions', [
                a(
                  href: cvPath,
                  classes: 'text-link',
                  download: cvFileName,
                  [Component.text('Download the PDF'), Component.text('↗')],
                ),
                a(
                  href: pageHref('/contact'),
                  classes: 'text-link',
                  [Component.text('Contact Sey'), Component.text('↗')],
                ),
              ]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }

  Component _cvSection(String title, List<Component> children) {
    return section(classes: 'cv-block', [
      h2([Component.text(title)]),
      ...children,
    ]);
  }

  Component _cvRole(
    String title,
    String org,
    String period,
    List<String> bullets,
  ) {
    return div(classes: 'cv-role', [
      div(classes: 'cv-role-head', [
        h3([Component.text(title)]),
        span(classes: 'cv-period', [Component.text(period)]),
      ]),
      p(classes: 'cv-org', [Component.text(org)]),
      if (bullets.isNotEmpty)
        ul(classes: 'cv-list', [
          for (final bullet in bullets) li([Component.text(bullet)]),
        ]),
    ]);
  }

  Component _cvProject(String title, String meta, List<String> bullets) {
    return div(classes: 'cv-role', [
      h3([Component.text(title)]),
      p(classes: 'cv-org', [Component.text(meta)]),
      ul(classes: 'cv-list', [
        for (final bullet in bullets) li([Component.text(bullet)]),
      ]),
    ]);
  }
}
