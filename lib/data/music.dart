class Beat {
  const Beat({
    required this.title,
    required this.file,
    required this.year,
  });

  final String title;
  final String file;
  final String year;

  String get previewPath => 'audio/beats/$file';
}

/// 25-second previews generated from the Keep The Faith Records folder.
/// Full tracks stay offline; only these clips are published.
const previewSeconds = 25;

const musicBeats = <Beat>[
  Beat(title: 'The Journey', file: 'the-journey.mp3', year: '2026'),
  Beat(title: 'The Boys', file: 'the-boys.mp3', year: '2026'),
  Beat(title: 'Peak', file: 'peak.mp3', year: '2026'),
  Beat(title: 'Don’t Lose GOD', file: 'dont-loose-god.mp3', year: '2026'),
  Beat(title: 'Warrior', file: 'warrior.mp3', year: '2026'),
  Beat(title: 'My Comeback', file: 'my-comeback.mp3', year: '2026'),
  Beat(title: 'Keep the Faith', file: 'keep-the-faith.mp3', year: '2026'),
  Beat(title: 'Denuda', file: 'denuda.mp3', year: '2026'),
  Beat(title: 'Miss Caro Prototype', file: 'miss-caro-prototype.mp3', year: '2026'),
  Beat(title: 'Caro', file: 'caro.mp3', year: '2026'),
  Beat(title: 'Don’t Go Away', file: 'dont-go-away.mp3', year: '2026'),
  Beat(title: 'Reverse', file: 'reverse.mp3', year: '2026'),
  Beat(title: 'Banger', file: 'banger.mp3', year: '2026'),
  Beat(title: 'Faith', file: 'faith.mp3', year: '2025'),
];
