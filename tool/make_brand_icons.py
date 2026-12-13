"""Draw the Flutter-style "E" brand mark and export the favicon set."""

import os

from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WEB = os.path.join(ROOT, "web")
SCALE = 8
SIZE = 64 * SCALE
RADIUS = 15 * SCALE

E_PATHS = [
    ("#54C5F8", [(16, 9), (30, 9), (21, 55), (7, 55)]),
    ("#ffffff", [(29, 9), (56, 9), (50, 21), (24, 21)]),
    ("#eaf7ff", [(25, 26), (49, 26), (43, 38), (20, 38)]),
    ("#9adfff", [(21, 43), (43, 43), (37, 55), (15, 55)]),
]

SVG = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <defs>
    <linearGradient id="tile" x1="6" y1="2" x2="58" y2="64" gradientUnits="userSpaceOnUse">
      <stop offset="0" stop-color="#0b6bd6"/>
      <stop offset="0.55" stop-color="#0553b1"/>
      <stop offset="1" stop-color="#01579b"/>
    </linearGradient>
    <radialGradient id="glow" cx="0" cy="0" r="1">
      <stop offset="0" stop-color="#54c5f8" stop-opacity="0.5"/>
      <stop offset="1" stop-color="#54c5f8" stop-opacity="0"/>
    </radialGradient>
  </defs>
  <rect x="1" y="1" width="62" height="62" rx="15" fill="url(#tile)" stroke="#ffffff" stroke-opacity="0.22" stroke-width="1.5"/>
  <rect x="1" y="1" width="62" height="62" rx="15" fill="url(#glow)"/>
  <path d="M16 9h14l-9 46H7Z" fill="#54c5f8"/>
  <path d="M29 9h27l-6 12H24Z" fill="#ffffff"/>
  <path d="M25 26h24l-6 12H20Z" fill="#eaf7ff"/>
  <path d="M21 43h22l-6 12H15Z" fill="#9adfff"/>
</svg>
"""


def gradient() -> Image.Image:
    image = Image.new("RGB", (SIZE, SIZE))
    pixels = image.load()
    start = (11, 107, 214)
    mid = (5, 83, 177)
    end = (1, 87, 155)
    for y in range(SIZE):
        for x in range(SIZE):
            t = (x + y) / (2 * (SIZE - 1))
            if t < 0.55:
                local = t / 0.55
                color = tuple(
                    round(start[i] + (mid[i] - start[i]) * local) for i in range(3)
                )
            else:
                local = (t - 0.55) / 0.45
                color = tuple(
                    round(mid[i] + (end[i] - mid[i]) * local) for i in range(3)
                )
            pixels[x, y] = color
    return image


def render_master() -> Image.Image:
    tile_mask = Image.new("L", (SIZE, SIZE), 0)
    ImageDraw.Draw(tile_mask).rounded_rectangle(
        (0, 0, SIZE - 1, SIZE - 1), radius=RADIUS, fill=255
    )
    master = Image.new("RGBA", (SIZE, SIZE), (0, 0, 0, 0))
    master.paste(gradient(), (0, 0), tile_mask)

    draw = ImageDraw.Draw(master)
    for color, points in E_PATHS:
        draw.polygon([(x * SCALE, y * SCALE) for x, y in points], fill=color)

    stroke = Image.new("RGBA", (SIZE, SIZE), (0, 0, 0, 0))
    ImageDraw.Draw(stroke).rounded_rectangle(
        (SCALE, SCALE, SIZE - SCALE - 1, SIZE - SCALE - 1),
        radius=RADIUS,
        outline=(255, 255, 255, 56),
        width=round(1.5 * SCALE),
    )
    master.alpha_composite(stroke)
    return master


def main() -> None:
    master = render_master()
    master.resize((512, 512), Image.LANCZOS).save(
        os.path.join(WEB, "images", "icon-512.png")
    )
    master.resize((180, 180), Image.LANCZOS).save(
        os.path.join(WEB, "images", "apple-touch-icon.png")
    )
    master.resize((32, 32), Image.LANCZOS).save(
        os.path.join(WEB, "images", "favicon-32.png")
    )
    master.resize((64, 64), Image.LANCZOS).save(
        os.path.join(WEB, "favicon.ico"),
        sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64)],
    )
    with open(os.path.join(WEB, "favicon.svg"), "w", encoding="utf-8") as handle:
        handle.write(SVG)
    master.resize((256, 256), Image.LANCZOS).save(
        os.path.join(
            os.environ.get("TEMP", os.path.join(ROOT, "build")), "e-mark-preview.png"
        )
    )
    print("Wrote favicon.ico, favicon.svg, favicon-32.png, apple-touch-icon.png")


if __name__ == "__main__":
    main()
