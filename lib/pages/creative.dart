import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/section.dart';
import '../data/music.dart';
import '../data/site.dart';

class CreativePage extends StatelessComponent {
  const CreativePage({super.key});

  static const _skitClips = <_SkitClip>[
    _SkitClip(
      src: 'videos/skits/01-on-set.mp4',
      poster: 'images/skits/01-on-set.jpg',
      hold: 10000,
    ),
    _SkitClip(
      src: 'videos/skits/02-late-for-class.mp4',
      poster: 'images/skits/02-late-for-class.jpg',
    ),
    _SkitClip(
      src: 'videos/skits/03-single-crime.mp4',
      poster: 'images/skits/03-single-crime.jpg',
    ),
    _SkitClip(
      src: 'videos/skits/04-quiz-group.mp4',
      poster: 'images/skits/04-quiz-group.jpg',
    ),
    _SkitClip(
      src: 'videos/skits/05-exam-regret.mp4',
      poster: 'images/skits/05-exam-regret.jpg',
    ),
    _SkitClip(
      src: 'videos/skits/06-classroom-wide.mp4',
      poster: 'images/skits/06-classroom-wide.jpg',
    ),
    _SkitClip(
      src: 'videos/skits/07-home-scene.mp4',
      poster: 'images/skits/07-home-scene.jpg',
    ),
    _SkitClip(
      src: 'videos/skits/08-home-take.mp4',
      poster: 'images/skits/08-home-take.jpg',
    ),
    _SkitClip(
      src: 'videos/skits/09-single-crime-cut.mp4',
      poster: 'images/skits/09-single-crime-cut.jpg',
    ),
  ];

  static const _waveHeights = <int>[
    28,
    46,
    34,
    62,
    50,
    38,
    74,
    58,
    42,
    68,
    52,
    36,
    64,
    82,
    48,
    30,
    56,
    72,
    44,
    60,
    38,
    54,
    78,
    46,
    32,
    66,
    50,
    40,
    70,
    56,
    34,
    48,
  ];

  @override
  Component build(BuildContext context) {
    return div(classes: 'page creative-page', [
      pageMeta(
        title: 'Creative work — Emmanuel Sey',
        description:
            'Music production, beat previews, graphic design, and short-form content by Emmanuel Sey — the creative practice behind the code.',
        path: '/creative',
      ),
      section(
        classes: 'page-hero creative-hero',
        attributes: {'aria-labelledby': 'creative-title'},
        [
          div(classes: 'container page-hero-grid', [
            div(classes: 'page-hero-copy', [
              span(classes: 'eyebrow', [
                span([], classes: 'eyebrow-dot'),
                Component.text('Creative practice'),
              ]),
              h1(id: 'creative-title', classes: 'page-title', [
                Component.text('Code pays the bills. Creativity keeps me '),
                span(classes: 'text-gradient', [Component.text('curious.')]),
              ]),
              p(classes: 'page-lede', [
                Component.text(
                  'I produce music, design flyers and posters, and make short-form content. The mediums change, but the work is the same: find the feeling, remove what does not serve it, and make the result land.',
                ),
              ]),
              div(classes: 'about-tags', [
                span(classes: 'tag', [Component.text('Music production')]),
                span(classes: 'tag', [Component.text('Graphic design')]),
                span(classes: 'tag', [Component.text('Short-form content')]),
              ]),
            ]),
            div(classes: 'creative-collage', [
              div(classes: 'collage-disc', [
                span(classes: 'disc-label', [Component.text('KEEP THE FAITH')]),
                span([], classes: 'disc-hole'),
              ]),
              span(classes: 'collage-note', [Component.text('sound · type · motion')]),
            ]),
          ]),
        ],
      ),
      Section(
        id: 'music',
        eyebrow: 'Motion',
        title: 'Beats from Keep The Faith Records.',
        description:
            'Short previews from the catalogue. The full tracks stay offline — listen here, then ask for the one you want.',
        children: [
          div(
            classes: 'music-studio',
            attributes: {'data-beat-player': ''},
            [
              div(classes: 'music-panel', [
                div(classes: 'music-copy', [
                  span(classes: 'card-label card-label-light', [
                    Component.text('Keep The Faith Records'),
                  ]),
                  span(classes: 'beat-now-label', [
                    span([], classes: 'status-dot'),
                    span(
                      attributes: {'data-beat-state': ''},
                      [Component.text('Preview player')],
                    ),
                  ]),
                  h2(
                    attributes: {'data-beat-title': ''},
                    [Component.text(musicBeats.first.title)],
                  ),
                  p([
                    Component.text(
                      'A recent production from the catalogue. Building a track is a lot like building an interface: layer by layer, decision by decision, until the whole thing breathes.',
                    ),
                  ]),
                  div(classes: 'music-tags', [
                    span(classes: 'tag tag-light', [Component.text('Drill')]),
                    span(classes: 'tag tag-light', [Component.text('Afrobeat')]),
                    span(classes: 'tag tag-light', [Component.text('Hip Hop')]),
                    span(classes: 'tag tag-light', [Component.text('Gospel')]),
                  ]),
                  div(classes: 'music-actions', [
                    a(
                      href: 'mailto:$email?subject=${Uri.encodeComponent('Beat request — Keep The Faith Records')}',
                      classes: 'btn btn-light btn-sm',
                      [Component.text('Request the full beat')],
                    ),
                    a(
                      href: xUrl,
                      target: Target.blank,
                      classes: 'btn btn-outline-light btn-sm',
                      attributes: {'rel': 'noopener noreferrer'},
                      [Component.text('Follow on X')],
                    ),
                  ]),
                  p(classes: 'beat-note', [
                    Component.text(
                      'Preview only. Full beats are not downloadable here — ask and I’ll send the track.',
                    ),
                  ]),
                ]),
                div(classes: 'music-visual', [
                  div(
                    classes: 'wave',
                    attributes: {'aria-hidden': 'true'},
                    [
                      for (final height in _waveHeights)
                        span(
                          [],
                          classes: 'wave-bar',
                          styles: Styles(raw: {'--h': '$height%'}),
                        ),
                    ],
                  ),
                  div(classes: 'beat-deck', [
                    div(
                      classes: 'beat-vinyl',
                      attributes: {'aria-hidden': 'true'},
                      [
                        span(classes: 'beat-vinyl-label', [Component.text('KTF')]),
                        span([], classes: 'beat-vinyl-hole'),
                      ],
                    ),
                    button(
                      classes: 'beat-toggle',
                      attributes: {
                        'type': 'button',
                        'data-beat-toggle': '',
                        'aria-label': 'Play ${musicBeats.first.title} preview',
                      },
                      [
                        span(classes: 'beat-icon beat-icon-play', [_playIcon()]),
                        span(classes: 'beat-icon beat-icon-pause', [_pauseIcon()]),
                      ],
                    ),
                  ]),
                  div(classes: 'beat-progress', [
                    input(
                      classes: 'beat-seek',
                      disabled: true,
                      attributes: {
                        'type': 'range',
                        'min': '0',
                        'max': '100',
                        'value': '0',
                        'step': '0.1',
                        'data-beat-seek': '',
                        'aria-label': 'Preview position',
                      },
                    ),
                    div(classes: 'beat-time', [
                      span(
                        attributes: {'data-beat-current': ''},
                        [Component.text('0:00')],
                      ),
                      span([Component.text(' / 0:${previewSeconds.toString().padLeft(2, '0')}')]),
                    ]),
                  ]),
                  div(classes: 'music-meta', [
                    span([Component.text('SEY')]),
                    span([Component.text('KEEP THE FAITH RECORDS')]),
                  ]),
                ]),
              ]),
              div(classes: 'beat-library', [
                div(classes: 'beat-library-head', [
                  h3([Component.text('Keep the faith catalogue')]),
                  p([
                    Component.text(
                      '${musicBeats.length} beats · $previewSeconds-second previews',
                    ),
                  ]),
                ]),
                ul(classes: 'beat-list', [
                  for (var i = 0; i < musicBeats.length; i++)
                    li([
                      button(
                        classes: 'beat-row${i == 0 ? ' is-active' : ''}',
                        attributes: {
                          'type': 'button',
                          'data-beat-src': musicBeats[i].previewPath,
                          'data-beat-title': musicBeats[i].title,
                          'aria-pressed': i == 0 ? 'true' : 'false',
                        },
                        [
                          span(classes: 'beat-index', [
                            Component.text((i + 1).toString().padLeft(2, '0')),
                          ]),
                          span(classes: 'beat-row-copy', [
                            strong([Component.text(musicBeats[i].title)]),
                            span([Component.text('Preview · $previewSeconds sec')]),
                          ]),
                          span(classes: 'beat-year', [
                            Component.text(musicBeats[i].year),
                          ]),
                          span(
                            classes: 'beat-row-play',
                            attributes: {'aria-hidden': 'true'},
                            [
                              span(classes: 'beat-row-icon beat-row-icon-play', [_playIcon()]),
                              span(classes: 'beat-row-icon beat-row-icon-pause', [_pauseIcon()]),
                            ],
                          ),
                        ],
                      ),
                    ]),
                ]),
                p(classes: 'beat-library-note', [
                  Component.text(
                    'Previews are generated at 25 seconds. No full tracks are hosted on this site.',
                  ),
                ]),
              ]),
              span(
                classes: 'sr-only',
                attributes: {'data-beat-status': '', 'aria-live': 'polite'},
                [],
              ),
              Component.element(
                tag: 'noscript',
                children: [
                  p(classes: 'beat-noscript', [
                    Component.text(
                      'Enable JavaScript to play the previews, or email $email to request a beat.',
                    ),
                  ]),
                ],
              ),
            ],
          ),
        ],
      ),
      Section(
        id: 'design',
        eyebrow: 'Visual',
        title: 'Design & flyers.',
        description:
            'Posters, event flyers, and social graphics for community, mentorship, student, and small-business projects.',
        children: [
          div(classes: 'design-layout', [
            div(
              classes: 'flyer-column',
              attributes: {'data-reveal': ''},
              [
                article(
                  classes: 'flyer-card',
                  attributes: {
                    'data-flyer-card': '',
                    'role': 'button',
                    'tabindex': '0',
                    'aria-pressed': 'false',
                    'aria-label': 'Show the Mentorship with Cosmos flyer',
                  },
                  [
                    img(
                      src: 'images/mentorship-flyer.jpg',
                      alt:
                          'Mentorship with Cosmos flyer for a four-week online mentorship programme in collaboration with CCFS.',
                      width: 844,
                      height: 1080,
                      loading: MediaLoading.lazy,
                      classes: 'flyer-image',
                    ),
                    div(
                      classes: 'flyer-cover',
                      attributes: {'aria-hidden': 'true'},
                      [
                        span(classes: 'flyer-kicker', [Component.text('COSMOS × CCFS')]),
                        h3([Component.text('Mentorship\nwith Cosmos.')]),
                        span(classes: 'flyer-meta', [
                          Component.text('Programme flyer · 2026'),
                        ]),
                        span([], classes: 'poster-shape'),
                      ],
                    ),
                  ],
                ),
                p(
                  classes: 'flyer-hint',
                  attributes: {'data-flyer-hint': ''},
                  [
                    span([], classes: 'flyer-hint-dot'),
                    span(
                      attributes: {'data-flyer-hint-text': ''},
                      [Component.text('Click on the card to show flyer')],
                    ),
                  ],
                ),
              ],
            ),
            div(classes: 'design-notes', [
              _designNote(
                'Hierarchy first',
                'A flyer has a few seconds to explain itself. One clear headline, one supporting line, one action.',
              ),
              _designNote(
                'Type with intent',
                'I choose a typeface for the feeling, then keep the hierarchy disciplined so the message can breathe.',
              ),
              _designNote(
                'Make it useful',
                'Design is not decoration. It should make the next step obvious — especially on a phone screen.',
              ),
            ]),
          ]),
        ],
      ),
      Section(
        id: 'skits',
        eyebrow: 'Motion & words',
        title: 'Short-form content.',
        description:
            'Skit ideas, eFootball content, and the small experiments that make an idea legible on a vertical screen.',
        children: [
          div(classes: 'skit-feature', [
            div(
              classes: 'skit-stage',
              attributes: {'data-skit-stage': ''},
              [
                img(
                  src: 'images/skits/01-on-set.jpg',
                  alt: '',
                  width: 540,
                  height: 676,
                  loading: MediaLoading.eager,
                  classes: 'skit-fallback',
                  attributes: {'aria-hidden': 'true'},
                ),
                for (final clip in _skitClips) _skitLayer(clip),
                img(
                  src: 'images/skits/skit-photo.jpg',
                  alt: '',
                  width: 540,
                  height: 676,
                  loading: MediaLoading.lazy,
                  classes: 'skit-layer skit-photo',
                  attributes: {
                    'data-skit-photo': '',
                    'data-hold': '5000',
                    'aria-hidden': 'true',
                  },
                ),
                div(classes: 'skit-scrim', attributes: {'aria-hidden': 'true'}, []),
                div(classes: 'skit-footer', [
                  span(classes: 'skit-label', [Component.text('On camera')]),
                  div(classes: 'skit-footer-actions', [
                    span(classes: 'skit-muted', [Component.text('Muted reel')]),
                    button(
                      classes: 'skit-control',
                      attributes: {
                        'type': 'button',
                        'data-skit-toggle': '',
                        'aria-label': 'Pause background reel',
                        'aria-pressed': 'false',
                      },
                      [
                        span(
                          classes: 'skit-control-icon skit-control-pause',
                          [_pauseIcon()],
                        ),
                        span(
                          classes: 'skit-control-icon skit-control-play',
                          [_playIcon()],
                        ),
                      ],
                    ),
                  ]),
                ]),
              ],
            ),
            div(classes: 'skit-copy', [
              span(classes: 'card-label card-label-light', [
                Component.text('Short-form'),
              ]),
              h3([Component.text('Skit content')]),
              p([
                Component.text(
                  'Writing, shooting, and editing short skits about the small absurdities of student life, work, and growing up. The goal is simple: make someone laugh, then make them think.',
                ),
              ]),
              p(classes: 'skit-note', [
                Component.text(
                  'A muted background reel cycles through recent skits, behind-the-scenes moments, and a still from set.',
                ),
              ]),
              div(classes: 'skit-actions', [
                a(
                  href: skitsTiktokUrl,
                  target: Target.blank,
                  classes: 'btn btn-light btn-sm',
                  attributes: {'rel': 'noopener noreferrer'},
                  [Component.text('Watch skits on TikTok'), Component.text('↗')],
                ),
              ]),
            ]),
          ]),
          div(classes: 'content-grid', [
            div(classes: 'content-card', [
              span(classes: 'card-label', [Component.text('On the pitch')]),
              h3([Component.text('eFootball content')]),
              p([
                Component.text(
                  'Match moments, builds, and commentary for an audience that loves the game as much as I do.',
                ),
              ]),
              a(
                href: efootballTiktokUrl,
                target: Target.blank,
                classes: 'text-link',
                attributes: {'rel': 'noopener noreferrer'},
                [Component.text('Watch on TikTok'), Component.text('↗')],
              ),
            ]),
            div(classes: 'content-card', [
              span(classes: 'card-label', [Component.text('Behind the scenes')]),
              h3([Component.text('Process notes')]),
              p([
                Component.text(
                  'Short breakdowns of what I am making — the tools, the choices, and the things that did not work.',
                ),
              ]),
              a(
                href: xUrl,
                target: Target.blank,
                classes: 'text-link',
                attributes: {'rel': 'noopener noreferrer'},
                [Component.text('Follow along'), Component.text('↗')],
              ),
            ]),
          ]),
        ],
      ),
      section(
        classes: 'section creative-cta-section',
        attributes: {'aria-labelledby': 'creative-cta-title'},
        [
          div(classes: 'container', [
            div(classes: 'creative-cta', [
              span(classes: 'quote-mark', [Component.text('“')]),
              h2(id: 'creative-cta-title', [
                Component.text('The best ideas usually arrive wearing a different medium.'),
              ]),
              p([
                Component.text(
                  'If you need a flyer, a visual identity for a small project, or a creative collaborator who can also build the thing — say hello.',
                ),
              ]),
              div(classes: 'cta-actions', [
                a(
                  href: pageHref('/contact'),
                  classes: 'btn btn-primary',
                  [Component.text('Start a conversation')],
                ),
                a(
                  href: pageHref('/projects'),
                  classes: 'btn btn-ghost',
                  [Component.text('See the code')],
                ),
              ]),
            ]),
          ]),
        ],
      ),
    ]);
  }

  Component _skitLayer(_SkitClip clip) {
    return video(
      const [],
      classes: 'skit-layer',
      muted: true,
      attributes: {
        'playsinline': '',
        'preload': 'none',
        'aria-hidden': 'true',
        'data-skit-clip': '',
        'data-skit-src': clip.src,
        'data-skit-poster': clip.poster,
        'data-hold': '${clip.hold}',
      },
    );
  }

  Component _designNote(String title, String text) {
    return div(classes: 'design-note', [
      h3([Component.text(title)]),
      p([Component.text(text)]),
    ]);
  }

  Component _playIcon() {
    return svg(
      [
        path([], d: 'M8 5v14l11-7Z', attributes: {'fill': 'currentColor'}),
      ],
      viewBox: '0 0 24 24',
      classes: 'beat-icon-svg',
      attributes: {'aria-hidden': 'true'},
    );
  }

  Component _pauseIcon() {
    return svg(
      [
        path([], d: 'M7 5h4v14H7ZM13 5h4v14h-4Z', attributes: {'fill': 'currentColor'}),
      ],
      viewBox: '0 0 24 24',
      classes: 'beat-icon-svg',
      attributes: {'aria-hidden': 'true'},
    );
  }
}

class _SkitClip {
  const _SkitClip({
    required this.src,
    required this.poster,
    this.hold = 7000,
  });

  final String src;
  final String poster;
  final int hold;
}
