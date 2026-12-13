# Emmanuel Sey — portfolio

A fast, static, multi-page portfolio for **Emmanuel Ed-wilson Sey Jr.**, built with
[Jaspr](https://jaspr.site) and pre-rendered at build time. The visual language is
white, airy, and Flutter-inspired: Poppins, tight display type, rounded cards,
blue gradients, a Flutter-style app-icon “E” mark, a rolling “Meet Sey” button,
and automatic light/dark mode.

The site ships with:

- 9 top-level pages, 9 project detail pages, and a custom 404 page
- static SSG output — no server or database required
- accessible landmarks, skip link, focus states, reduced-motion support
- a small vanilla `web/js/site.js` for theme, menu, filters, the beat preview
  player, the skit reel, the flyer reveal, print, and the contact mailto form
- a downloadable CV, 14 beat previews, a muted skit reel, and an Open Graph
  share image
- GitHub Pages and Vercel deployment configuration

---

## 1. Requirements

| Tool | Version used | Notes |
| --- | --- | --- |
| Dart SDK | **3.13.1** | The project constraint is `^3.10.0`. Dart 3.10+ is required. |
| Jaspr CLI | **0.23.5** | Installed globally through `dart pub`. |
| jaspr | **^0.23.5** | Runtime package. |
| jaspr_router | **^0.9.0** | Multi-page routing. |
| Flutter | not required | The site is pure Dart/Jaspr; no Flutter SDK needed to build it. |
| Python 3 | optional | Only for the local static preview server command below. |

Check your Dart version:

```bash
dart --version
```

Install Dart from <https://dart.dev/get-dart> if needed.

---

## 2. Install

From the project folder:

```bash
dart pub global activate jaspr_cli 0.23.5
dart pub get
```

On Windows, if the `jaspr` command is not found, either use the global runner:

```powershell
dart pub global run jaspr_cli:jaspr <command>
```

or add the Pub cache bin folder to your user `PATH`:

```text
%LOCALAPPDATA%\Pub\Cache\bin
```

On macOS/Linux the folder is usually `$HOME/.pub-cache/bin`.

---

## 3. Run locally

```bash
dart pub global run jaspr_cli:jaspr serve
```

Open <http://localhost:8080>. If `jaspr` is on your `PATH`, the shorter form works:

```bash
jaspr serve
```

The dev server supports hot reload. Stop it with `Ctrl+C`.

### Serve the built site instead

This is the closest preview to production, and it verifies that directory routes
such as `/projects/sey-less/` work:

```bash
dart pub global run jaspr_cli:jaspr build
python -m http.server 8080 -d build/jaspr
```

Open <http://localhost:8080>. Do **not** open `build/jaspr/index.html` directly
with `file://`; the `<base>` element and root-relative asset paths need an HTTP
server.

---

## 4. Build

Root deployment (for example `https://example.com/` or Vercel):

```bash
dart pub global run jaspr_cli:jaspr build \
  --dart-define=SITE_URL=https://example.com
```

GitHub Pages project site (repository subfolder):

```bash
dart pub global run jaspr_cli:jaspr build \
  --dart-define=SITE_BASE=/sey_portfolio/ \
  --dart-define=SITE_URL=https://ed-wilson10.github.io/sey_portfolio
```

PowerShell uses backticks for line continuation, or put the command on one line:

```powershell
dart pub global run jaspr_cli:jaspr build --dart-define=SITE_BASE=/sey_portfolio/ --dart-define=SITE_URL=https://ed-wilson10.github.io/sey_portfolio
```

Output: **`build/jaspr/`**.

After every production build, add the GitHub Pages 404 fallback:

```powershell
Copy-Item build\jaspr\404\index.html build\jaspr\404.html -Force
Copy-Item web\.nojekyll build\jaspr\.nojekyll -Force
```

```bash
cp build/jaspr/404/index.html build/jaspr/404.html
cp web/.nojekyll build/jaspr/.nojekyll
```

`web/.nojekyll` is copied automatically by `jaspr build`; the explicit copy is a
safe fallback. The generated route list includes:

```text
/                          /projects/sey-less/
/about/                    /projects/shuttle-pass/
/projects/                 /projects/scholar-pulse/
/skills/                   /projects/buildathon-2026/
/experience/               /projects/duke-lms/
/cv/                       /projects/hall-hub/
/leadership/               /projects/flutter-practice/
/creative/                 /projects/youtube-clone/
/contact/                  /projects/qr-code-component/
/404/
```

Every project detail page is an explicit Jaspr `Route`; that is why static
generation can emit all nine pages without a dynamic server.

---

## 5. Deploy to GitHub Pages

The included workflow is `.github/workflows/pages.yml`. It builds with the
correct repository subfolder base path, writes `404.html` and `.nojekyll`, and
deploys with the official Pages actions.

1. Push the project to GitHub on the `main` branch.
2. Open **Settings → Pages → Build and deployment**.
3. Set **Source** to **GitHub Actions**.
4. Push to `main` (or run the workflow manually).
5. The site appears at `https://<user>.github.io/<repo>/` for a project site, or
   at `https://<user>.github.io/` for a `<user>.github.io` repository.

The workflow detects the special `<user>.github.io` repository and uses `/` as
the base path. For a **custom domain**, change the build step to:

```yaml
--dart-define=SITE_BASE=/
--dart-define=SITE_URL=https://your-domain.com
```

and add the custom domain in **Settings → Pages → Custom domain**. Do not leave
`SITE_BASE` as `/<repo>/` when the site is served from a domain root.

### Why the base path matters

Jaspr copies `web/styles.css` to `build/jaspr/styles.css`. The page head contains:

```html
<base href="/sey_portfolio/">
<link href="styles.css" rel="stylesheet">
```

The browser resolves `styles.css` to `/sey_portfolio/styles.css`. Navigation
links are deliberately relative (`about/`, `projects/sey-less/`), so they also
resolve through the `<base>` element. If the base is wrong, the HTML loads but
the CSS, images, CV, audio previews, and internal links return 404.

---

## 6. Deploy to Vercel

Vercel’s default build image does not include Dart. This repository includes:

- `vercel.json` — build command and output directory
- `tool/vercel-build.sh` — downloads Dart 3.13.1, installs Jaspr, builds, and
  prepares `404.html`

Steps:

1. Push the repository to GitHub/GitLab/Bitbucket.
2. In Vercel, choose **Add New → Project** and import it.
3. Framework preset: **Other**. The checked-in `vercel.json` supplies:
   - Build Command: `bash tool/vercel-build.sh`
   - Output Directory: `build/jaspr`
4. Deploy. Vercel serves the static output at the domain root, so the build uses
   `SITE_BASE=/`.
5. `SITE_URL` is derived from `VERCEL_PROJECT_PRODUCTION_URL` for production and
   `VERCEL_URL` for previews. If you use a custom domain, set the production
   domain in Vercel; the canonical and Open Graph tags will use it.

The script pins Dart **3.13.1**. If you upgrade the SDK, change `DART_VERSION`
and the Dart version in `.github/workflows/pages.yml` together.

### Manual Vercel deploy

```bash
dart pub global run jaspr_cli:jaspr build \
  --dart-define=SITE_BASE=/ \
  --dart-define=SITE_URL=https://your-project.vercel.app
npx vercel deploy build/jaspr --prod
```

The checked-in Vercel configuration is preferable because it builds on every
push instead of relying on a local build.

---

## 7. Project structure

```text
sey_portfolio/
├─ .github/
│  └─ workflows/
│     └─ pages.yml                 # GitHub Pages build + deploy
├─ lib/
│  ├─ app.dart                     # Shell, navbar, footer, all routes
│  ├─ main.client.dart             # Client entrypoint
│  ├─ main.client.options.dart
│  ├─ main.server.dart             # Document head, base href, global meta
│  ├─ main.server.options.dart
│  ├─ components/
│  │  ├─ e_logo.dart               # Flutter-style app-icon “E” SVG
│  │  ├─ footer.dart
│  │  ├─ meet_button.dart          # Rolling “Meet Sey” button
│  │  ├─ navbar.dart               # Desktop nav, theme toggle, mobile menu
│  │  ├─ project_card.dart         # Project card + generated cover
│  │  ├─ section.dart              # Section wrapper + pageMeta helper
│  │  ├─ skill_card.dart
│  │  └─ timeline_item.dart
│  ├─ data/
│  │  ├─ music.dart                # Beat titles, files, years, preview length
│  │  ├─ projects.dart             # All project content and links
│  │  ├─ site.dart                 # Site constants + URL helpers
│  │  └─ skills.dart               # Skills, tools, certifications
│  └─ pages/
│     ├─ about.dart
│     ├─ contact.dart
│     ├─ creative.dart
│     ├─ experience.dart           # ExperiencePage + CvPage
│     ├─ home.dart
│     ├─ leadership.dart
│     ├─ not_found.dart
│     ├─ project_detail.dart
│     ├─ projects.dart
│     └─ skills.dart
├─ tool/
│  ├─ make_beat_previews.py         # 25-second previews from the beat folder
│  ├─ make_brand_icons.py           # SVG, PNG and ICO favicon set
│  ├─ make_skit_reel.py             # Muted 4:5 clips for the background reel
│  └─ vercel-build.sh              # Dart installer + Vercel build
├─ web/
│  ├─ .nojekyll
│  ├─ favicon.ico
│  ├─ favicon.svg
│  ├─ styles.css                   # All visual styling and responsive rules
│  ├─ audio/
│  │  └─ beats/                    # 25-second MP3 previews (no full tracks)
│  ├─ documents/
│  │  └─ Emmanuel_Sey_CV_Flutter_Mobile_Developer.pdf
│  ├─ images/
│  │  ├─ apple-touch-icon.png
│  │  ├─ favicon-32.png
│  │  ├─ mentorship-flyer.jpg
│  │  ├─ og-cover.jpg
│  │  ├─ sey-portrait.jpg
│  │  └─ skits/                    # Reel posters + on-set still
│  ├─ videos/
│  │  └─ skits/                    # Nine muted background clips
│  └─ js/
│     └─ site.js                   # Theme, menu, filters, player, reel, mailto
├─ .gitignore
├─ analysis_options.yaml
├─ pubspec.lock
├─ pubspec.yaml
├─ README.md
└─ vercel.json
```

`main.client.options.dart` and `main.server.options.dart` are generated by the
Jaspr CLI and should normally be left alone.

---

## 8. Where to edit content

| Content | File |
| --- | --- |
| Name, email, phone, social URLs, CV path | `lib/data/site.dart` |
| Project list, filters, detail copy, links | `lib/data/projects.dart` |
| Skills, toolbelt, certifications | `lib/data/skills.dart` |
| Beat titles, files, and years | `lib/data/music.dart` |
| Home page sections | `lib/pages/home.dart` |
| About, leadership, creative, contact copy | matching file in `lib/pages/` |
| CV page markup | `CvPage` in `lib/pages/experience.dart` |
| Navigation labels | `navItems` in `lib/data/site.dart` |
| Colors, spacing, type, dark mode | `web/styles.css` |
| Theme/menu/filter/player/reel/flyer behaviour | `web/js/site.js` |
| Global head tags | `lib/main.server.dart` |
| Per-page title, description, OG tags | `pageMeta(...)` in `lib/components/section.dart` |

The CV download is a verbatim copy of the Flutter / mobile developer CV:

```text
C:\Users\edsey\Desktop\Flutter CV\Emmanuel_Sey_CV_Flutter_Mobile_Developer.pdf
→ web/documents/Emmanuel_Sey_CV_Flutter_Mobile_Developer.pdf
```

Replace that PDF and keep the same filename, or update `cvFileName` in
`lib/data/site.dart`. The online CV page mirrors this PDF.

### Beat previews

The Creative page plays 25-second MP3 previews generated from:

```text
C:\Users\edsey\Desktop\Keep The Faith Records
```

Only top-level MP3 files are read, so `KTF Archives` is ignored. Regenerate
after adding or changing beats:

```powershell
python -m pip install imageio-ffmpeg
python tool/make_beat_previews.py "C:\Users\edsey\Desktop\Keep The Faith Records"
```

Each preview is 25 seconds starting 15 seconds into the track. If you change
`PREVIEW_SECONDS`, update `previewSeconds` in `lib/data/music.dart` too. Then
update the titles or order in that file if needed. Only the preview clips are
copied into `web/audio/beats/`; the full tracks are never published. Kelmah’s
Beat is excluded from both the catalogue and the generator.

### Skit reel

The Creative page plays a muted background reel from:

```text
C:\Users\edsey\Desktop\skits
```

The clip order, start times, and hold lengths live in
`tool/make_skit_reel.py` and `_skitClips` in `lib/pages/creative.dart`.
Regenerate the web clips after changing the source videos:

```powershell
python tool/make_skit_reel.py "C:\Users\edsey\Desktop\skits"
```

Each clip is trimmed to a 4:5 portrait, encoded at 540 × 676 and 24 fps, and
stripped of audio. The first clip runs for about 10 seconds in the browser; the
rest advance on a short timer, followed by the on-set still and a loop. The
reel pauses when it leaves the viewport and respects `prefers-reduced-motion`.

The mentorship flyer is:

```text
web/images/mentorship-flyer.jpg   (844 × 1080)
```

It is copied from the supplied flyer and revealed by clicking its cover. The E
app icon is generated into `favicon.svg`, `favicon.ico`, and the PNG icons with:

```powershell
python tool/make_brand_icons.py
```

The portrait is:

```text
web/images/sey-portrait.jpg   (810 × 1080)
```

It was copied from the supplied portrait. Replace it with the same aspect ratio
or update the `img` dimensions in `lib/pages/home.dart`.

---

## 9. Placeholders and content to confirm

These are intentional, so nothing invents a URL or a claim:

| Location | Placeholder / note |
| --- | --- |
| Canonical and Open Graph URLs | `SITE_URL` defaults to `[SITE_URL]`; set it with `--dart-define=SITE_URL=...` at build time. |
| SeyLess | `Store demo` → `[LINK]` |
| ScholarPulse | `Live demo` → `Demo on request` |
| Builders Buildathon 2026 | `Submission repository` → `[LINK]`; `Write-up` → `[LINK]` |
| Duke LMS | `Source code` → `[LINK]`; `Case study` → `[LINK]` |
| HallHub | `Repository` → `[LINK]`; `Case study` → `[LINK]` |
| Creative → Music | The site hosts only 25-second previews in `web/audio/beats/`; full tracks are shared on request. |
| Creative → Skits | Links point to `@seyedwilson` and `@sey.efootball` on TikTok. |
| Leadership | “Career and Investment Summit” and “Success Africa” descriptions are cautious/generic because the exact roles and dates are not documented. Confirm before publishing. |
| CV | `web/documents/Emmanuel_Sey_CV_Flutter_Mobile_Developer.pdf` is the December 2026 Flutter CV. Replace it when the CV changes. |
| Social preview image | `web/images/og-cover.jpg` is generated from the portrait and brand colors. Replace it if the portrait or E mark changes. |

Search for `[LINK]` and `[SITE_URL]` before launch:

```powershell
Select-String -Path lib\**\*.dart,README.md -Pattern '\[LINK\]|\[SITE_URL\]'
```

```bash
grep -RIn "\[LINK\]\|\[SITE_URL\]" lib README.md
```

Also confirm the two leadership descriptions and the “2027 expected graduation”
year against the current academic timeline.

---

## 10. Likely errors and fixes

### `jaspr` is not recognized

The Dart SDK is installed but the Pub cache bin is not on `PATH`. Use:

```bash
dart pub global run jaspr_cli:jaspr build
```

or add `%LOCALAPPDATA%\Pub\Cache\bin` (Windows) / `$HOME/.pub-cache/bin`
(macOS/Linux) to `PATH`, then reopen the terminal.

### `The current Dart SDK version is ...`

The project needs Dart **3.10.0 or newer** (`^3.10.0`). Upgrade Dart, then:

```bash
dart pub get
```

### `jaspr build` succeeds but the site has no styles on GitHub Pages

The `<base href>` is wrong. Rebuild with the repository subfolder:

```bash
--dart-define=SITE_BASE=/sey_portfolio/
```

Keep both leading and trailing slashes. For a custom domain or a
`<user>.github.io` repository, use `/`.

### Internal links 404 on GitHub Pages, but the home page works

The same base-path issue as above, or the Pages source is set to a branch that
does not contain `build/jaspr`. Use the included Actions workflow (Source:
**GitHub Actions**) and confirm the uploaded artifact is `build/jaspr`.

### The 404 page does not appear

GitHub Pages looks for `404.html` at the site root. The build emits
`404/index.html`; copy it after building:

```powershell
Copy-Item build\jaspr\404\index.html build\jaspr\404.html -Force
```

The workflow and Vercel script already do this.

### Downloading the CV returns 404

Confirm the exact case-sensitive path:

```text
web/documents/Emmanuel_Sey_CV_Flutter_Mobile_Developer.pdf
```

GitHub Pages and Vercel are case-sensitive even when Windows is not. The public
URL is `documents/Emmanuel_Sey_CV_Flutter_Mobile_Developer.pdf` through the base
path.

### Images or fonts are missing when opening `index.html` directly

Do not open the file with `file://`. The `<base>` element and relative assets
need an HTTP origin. Run `python -m http.server 8080 -d build/jaspr` and open
`http://localhost:8080`.

### A project detail route is blank after adding a project

Static mode does not discover dynamic routes. Add an explicit route in
`lib/app.dart`:

```dart
Route(
  path: '/projects/my-project',
  builder: (context, state) => const ProjectDetailPage(slug: 'my-project'),
),
```

Also add the project record to `lib/data/projects.dart`.

### Analyzer error: “1 positional argument expected” when editing a Jaspr component

Jaspr HTML constructors take the child list as the **first positional**
argument:

```dart
span([Component.text('Hello')], classes: 'label')
```

not `span(classes: 'label', [Component.text('Hello')])`. This project already
passes `dart analyze` with no issues.

### Dark mode looks wrong / flashes white

The inline script in `lib/main.server.dart` sets `data-theme` before the body
renders. The toggle persists the choice in `localStorage`. If you add a new theme
token, define it in both `:root` and `[data-theme="dark"]` in `web/styles.css`.

### The contact form does not send email

It is intentionally a `mailto:` form: `web/js/site.js` builds a message and opens
the visitor’s email app. There is no backend. For real form delivery, connect a
service such as Formspree, Basin, or a serverless function and replace the submit
handler.

### Fonts do not load offline

Poppins is loaded from Google Fonts. For a fully offline build, download the
WOFF2 files, place them in `web/fonts/`, add `@font-face` rules, and remove the
Google Fonts links in `lib/main.server.dart`.

---

## 11. Quality checks

```bash
dart format lib
dart analyze
dart pub global run jaspr_cli:jaspr build
```

The project currently passes all three. A production build emits 19 HTML routes
plus the 404 fallback, the CV PDF, the portrait, the Open Graph image, icons,
CSS, and the small site script.

## 12. Credits

- Design and content: Emmanuel Ed-wilson Sey Jr.
- Framework: Jaspr 0.23.5
- Typeface: Poppins (Google Fonts)
- Portrait and CV: supplied by Emmanuel
