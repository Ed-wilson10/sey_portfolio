import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/footer.dart';
import 'components/navbar.dart';
import 'data/projects.dart';
import 'pages/about.dart';
import 'pages/contact.dart';
import 'pages/creative.dart';
import 'pages/experience.dart';
import 'pages/home.dart';
import 'pages/leadership.dart';
import 'pages/not_found.dart';
import 'pages/project_detail.dart';
import 'pages/projects.dart';
import 'pages/skills.dart';

class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      id: 'top',
      classes: 'site-shell',
      [
        a(
          href: '#main',
          classes: 'skip-link',
          [Component.text('Skip to content')],
        ),
        const Navbar(),
        Component.element(
          tag: 'main',
          id: 'main',
          classes: 'site-main',
          children: [
            Router(
              routes: [
                Route(path: '/', builder: (context, state) => const HomePage()),
                Route(path: '/about', builder: (context, state) => const AboutPage()),
                Route(path: '/projects', builder: (context, state) => const ProjectsPage()),
                for (final project in projects)
                  Route(
                    path: '/projects/${project.slug}',
                    builder: (context, state) => ProjectDetailPage(project: project),
                  ),
                Route(path: '/skills', builder: (context, state) => const SkillsPage()),
                Route(path: '/experience', builder: (context, state) => const ExperiencePage()),
                Route(path: '/cv', builder: (context, state) => const CvPage()),
                Route(path: '/leadership', builder: (context, state) => const LeadershipPage()),
                Route(path: '/creative', builder: (context, state) => const CreativePage()),
                Route(path: '/contact', builder: (context, state) => const ContactPage()),
                Route(path: '/404', builder: (context, state) => const NotFoundPage()),
              ],
              errorBuilder: (context, state) => const NotFoundPage(),
            ),
          ],
        ),
        const Footer(),
      ],
    );
  }
}
