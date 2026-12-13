"""Create short, non-downloadable previews from the Keep The Faith beat folder.

Usage:
    python tool/make_beat_previews.py "C:\\path\\to\\Keep The Faith Records"

Only MP3 files in the top-level folder are read, so "KTF Archives" is ignored.
Each preview is 25 seconds starting 15 seconds in, with a short fade in/out.
"""

import os
import re
import subprocess
import sys

try:
    import imageio_ffmpeg
except ImportError:
    print("Install imageio-ffmpeg first: python -m pip install imageio-ffmpeg")
    raise SystemExit(1)

PREVIEW_SECONDS = 25
START_SECONDS = 15
BITRATE = "96k"
SKIP = {"Kelmah's Beat"}

TITLES = {
    "Banger": "Banger",
    "Caro": "Caro",
    "Denuda": "Denuda",
    "Don't Go Away": "Don't Go Away",
    "Don't Loose GOD": "Don't Loose GOD",
    "Faith": "Faith",
    "Keep the faith": "Keep the Faith",
    "Kelmah's Beat": "Kelmah's Beat",
    "Miss Caro Prototype": "Miss Caro Prototype",
    "myComeback": "My Comeback",
    "Peak": "Peak",
    "reverse": "Reverse",
    "The Boys": "The Boys",
    "The Journey": "The Journey",
    "Warrior": "Warrior",
}


def slugify(name: str) -> str:
    slug = name.lower().replace("'", "").replace("’", "")
    slug = re.sub(r"[^a-z0-9]+", "-", slug)
    return slug.strip("-")


def main() -> None:
    if len(sys.argv) < 2:
        print(__doc__)
        raise SystemExit(1)

    source = os.path.abspath(sys.argv[1])
    if not os.path.isdir(source):
        print(f"Not a folder: {source}")
        raise SystemExit(1)

    project_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    output = os.path.join(project_root, "web", "audio", "beats")
    os.makedirs(output, exist_ok=True)

    ffmpeg = imageio_ffmpeg.get_ffmpeg_exe()
    tracks = sorted(
        name
        for name in os.listdir(source)
        if name.lower().endswith(".mp3")
        and os.path.splitext(name)[0] not in SKIP
    )

    for name in tracks:
        base = os.path.splitext(name)[0]
        title = TITLES.get(base, base)
        target = os.path.join(output, f"{slugify(title)}.mp3")
        command = [
            ffmpeg,
            "-hide_banner",
            "-loglevel",
            "error",
            "-y",
            "-ss",
            str(START_SECONDS),
            "-t",
            str(PREVIEW_SECONDS),
            "-i",
            os.path.join(source, name),
            "-af",
            f"afade=t=in:st=0:d=1,afade=t=out:st={PREVIEW_SECONDS - 1}:d=1",
            "-map_metadata",
            "-1",
            "-metadata",
            f"title={title}",
            "-metadata",
            "artist=Keep The Faith Records",
            "-metadata",
            "album=Keep The Faith Records",
            "-codec:a",
            "libmp3lame",
            "-b:a",
            BITRATE,
            "-ar",
            "44100",
            "-ac",
            "2",
            target,
        ]
        subprocess.run(command, check=True)
        size = os.path.getsize(target) / 1024
        print(f"{title:<26} -> {os.path.basename(target):<28} {size:7.0f} KB")

    print(f"\nWrote {len(tracks)} previews to {output}")


if __name__ == "__main__":
    main()
