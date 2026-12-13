class SkillGroup {
  const SkillGroup({
    required this.title,
    required this.kicker,
    required this.description,
    required this.icon,
    required this.skills,
  });

  final String title;
  final String kicker;
  final String description;

  /// Icon key used by `SkillCard`: mobile, web, cloud, code, tools, spark.
  final String icon;
  final List<String> skills;
}

const skillGroups = <SkillGroup>[
  SkillGroup(
    title: 'Mobile',
    kicker: 'Flutter first',
    description:
        'Cross-platform Android apps with clear flows, reusable widgets, and layouts that adapt from phones to tablets.',
    icon: 'mobile',
    skills: [
      'Flutter',
      'Dart',
      'Material Design',
      'Responsive layouts',
      'Adaptive layouts',
      'Reusable widgets',
      'Android builds',
      'APK packaging',
    ],
  ),
  SkillGroup(
    title: 'State & architecture',
    kicker: 'Predictable by design',
    description: 'Separating UI, state, and data so features stay easy to test, change, and hand over.',
    icon: 'code',
    skills: [
      'Provider / ChangeNotifier',
      'Riverpod (AsyncNotifier)',
      'Navigator 2.0',
      'GoRouter',
      'Widget composition',
      'Clean architecture',
      'App lifecycle',
      'Debugging',
    ],
  ),
  SkillGroup(
    title: 'APIs & data',
    kicker: 'Connected apps',
    description: 'Fetching, parsing, and storing real data with explicit loading, empty, and error states.',
    icon: 'tools',
    skills: [
      'REST APIs',
      'JSON',
      'http',
      'Async Dart',
      'Firebase Auth',
      'SQLite',
      'Supabase',
      'PostgreSQL',
    ],
  ),
  SkillGroup(
    title: 'Web & backend',
    kicker: 'The other side',
    description: 'Full-stack work across React and Next.js frontends with Django REST APIs and JWT auth.',
    icon: 'web',
    skills: [
      'React',
      'Next.js 15',
      'Django REST Framework',
      'JWT',
      'TypeScript',
      'JavaScript',
      'Python',
      'HTML5',
      'CSS3',
    ],
  ),
  SkillGroup(
    title: 'Cloud & AWS',
    kicker: 'Certified foundations',
    description:
        'Cloud fundamentals from the AmaliTech AWS re/Start programme, backed by the AWS Cloud Practitioner certification.',
    icon: 'cloud',
    skills: [
      'AWS Cloud Practitioner',
      'IAM',
      'EC2',
      'S3',
      'VPC',
      'Linux',
      'Networking',
      'Security',
    ],
  ),
  SkillGroup(
    title: 'Tools & design',
    kicker: 'Day-to-day kit',
    description: 'Version control, CI, deployment, testing, and the design tools that keep the work moving.',
    icon: 'spark',
    skills: [
      'Git & GitHub',
      'GitHub Actions',
      'VS Code',
      'Vercel',
      'Maven',
      'pytest',
      'Google Stitch',
      'Canva',
      'AI-assisted workflows',
    ],
  ),
];

const toolbelt = <String>[
  'Flutter',
  'Dart',
  'Riverpod',
  'GoRouter',
  'Firebase',
  'React',
  'Next.js',
  'Django',
  'Python',
  'AWS',
  'PostgreSQL',
  'Supabase',
  'Git',
  'GitHub Actions',
  'Stitch',
];
