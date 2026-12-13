"""Build the muted skit background clips used on the Creative page.

Usage:
    python tool/make_skit_reel.py "C:\\Users\\edsey\\Desktop\\skits"

Every source is trimmed, scaled to a 4:5 portrait, and stripped of audio so the
background reel stays small and never autoplays sound.
"""

import os
import subprocess
import sys

try:
    import imageio_ffmpeg
except ImportError:
    print("Install imageio-ffmpeg first: python -m pip install imageio-ffmpeg")
    raise SystemExit(1)

# (source file, output file, start second, duration seconds)
CLIPS = [
    ("lv_7695396625488989460_20261111175255.mp4", "01-on-set.mp4", 0.5, 10),
    ("2026-11-15-172409154.mp4", "02-late-for-class.mp4", 1, 7),
    ("IMG_0944.MOV", "03-single-crime.mp4", 1, 7),
    ("lv_0_20261102174213.mp4", "04-quiz-group.mp4", 1, 7),
    ("lv_0_20261204123254.mp4", "05-exam-regret.mp4", 1, 7),
    ("IMG_8737.MOV", "06-classroom-wide.mp4", 1, 7),
    ("VID_20261101_105704_380_bsl.mp4", "07-home-scene.mp4", 1, 7),
    ("video_2026-12-13_13-32-54.mp4", "08-home-take.mp4", 1, 7),
    ("video_2026-12-13_13-32-44.mp4", "09-single-crime-cut.mp4", 1, 7),
]


def main() -> None:
    if len(sys.argv) < 2:
        print(__doc__)
        raise SystemExit(1)

    source = os.path.abspath(sys.argv[1])
    if not os.path.isdir(source):
        print(f"Not a folder: {source}")
        raise SystemExit(1)

    project_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    video_out = os.path.join(project_root, "web", "videos", "skits")
    poster_out = os.path.join(project_root, "web", "images", "skits")
    os.makedirs(video_out, exist_ok=True)
    os.makedirs(poster_out, exist_ok=True)

    ffmpeg = imageio_ffmpeg.get_ffmpeg_exe()

    for name, output, start, duration in CLIPS:
        src = os.path.join(source, name)
        if not os.path.isfile(src):
            print(f"Skip missing source: {name}")
            continue

        target = os.path.join(video_out, output)
        poster = os.path.join(poster_out, f"{os.path.splitext(output)[0]}.jpg")
        video_filter = (
            "scale=540:676:force_original_aspect_ratio=increase,"
            "crop=540:676:(in_w-540)/2:(in_h-676)*0.2,fps=24"
        )
        subprocess.run(
            [
                ffmpeg,
                "-hide_banner",
                "-loglevel",
                "error",
                "-y",
                "-ss",
                str(start),
                "-t",
                str(duration),
                "-i",
                src,
                "-vf",
                video_filter,
                "-an",
                "-c:v",
                "libx264",
                "-preset",
                "medium",
                "-crf",
                "29",
                "-profile:v",
                "main",
                "-pix_fmt",
                "yuv420p",
                "-movflags",
                "+faststart",
                target,
            ],
            check=True,
        )
        subprocess.run(
            [
                ffmpeg,
                "-hide_banner",
                "-loglevel",
                "error",
                "-y",
                "-ss",
                "0.5",
                "-i",
                target,
                "-frames:v",
                "1",
                "-vf",
                "scale=360:450",
                "-q:v",
                "4",
                poster,
            ],
            check=True,
        )
        size = os.path.getsize(target) / 1024
        print(f"{output:<28} {duration:>3}s  {size:7.0f} KB")

    print(f"\nWrote {len(CLIPS)} clips to {video_out}")


if __name__ == "__main__":
    main()
