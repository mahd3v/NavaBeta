#!/usr/bin/env python3
"""Fetch binary assets that are not stored in this text-only repository.

- Vazirmatn (OFL) Persian font weights from the upstream project.
- HyperMaterialIcons.otf and widget preview images from the pinned
  upstream Flutify commit (MIT, see LICENSE / THIRD_PARTY_NOTICES.md).
- Generates the Nava Beta launcher icons.
"""
import pathlib
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
UPSTREAM = "https://raw.githubusercontent.com/is-hp-is-mad/Flutify/6e5ad6eb953e4a32a4e2088d1ffe4f39471fbd64"
VAZIR = "https://github.com/rastikerdar/vazirmatn/raw/master/fonts/ttf"


def fetch(url: str, dest: pathlib.Path) -> None:
    dest.parent.mkdir(parents=True, exist_ok=True)
    print("fetch", url, "->", dest.relative_to(ROOT))
    urllib.request.urlretrieve(url, dest)


def main() -> None:
    for weight in ("Regular", "Medium", "SemiBold", "Bold"):
        fetch(
            f"{VAZIR}/Vazirmatn-{weight}.ttf",
            ROOT / f"assets/fonts/Vazirmatn/Vazirmatn-{weight}.ttf",
        )
    fetch(
        f"{UPSTREAM}/rust/assets/playplay_lifted.bin.z",
        ROOT / "rust/assets/playplay_lifted.bin.z",
    )
    fetch(
        f"{UPSTREAM}/assets/fonts/HyperMaterialIcons.otf",
        ROOT / "assets/fonts/HyperMaterialIcons.otf",
    )
    res = ROOT / "android/app/src/main/res"
    for folder in (
        "drawable-nodpi",
        "drawable-en-nodpi",
        "drawable-ja-nodpi",
        "drawable-zh-rHK-nodpi",
        "drawable-zh-rTW-nodpi",
    ):
        for name in (
            "widget_preview_now_playing.webp",
            "widget_preview_album_card.webp",
            "widget_preview_cover.webp",
            "widget_preview_up_next.webp",
        ):
            # Only the default folder carries every preview upstream.
            if folder != "drawable-nodpi" and name in (
                "widget_preview_now_playing.webp",
                "widget_preview_cover.webp",
            ):
                continue
            fetch(f"{UPSTREAM}/android/app/src/main/res/{folder}/{name}",
                  res / folder / name)
    make_icons(res)


def make_icons(res: pathlib.Path) -> None:
    from PIL import Image, ImageDraw

    def note(draw, cx, cy, s, color):
        # Eighth note: two heads, stems and a beam.
        r = 0.16 * s
        for dx, dy in ((-0.22, 0.24), (0.24, 0.14)):
            x, y = cx + dx * s, cy + dy * s
            draw.ellipse([x - r, y - r * 0.78, x + r, y + r * 0.78], fill=color)
        w = max(2, int(0.07 * s))
        x1, y1 = cx - 0.22 * s + r * 0.85, cy + 0.24 * s
        x2, y2 = cx + 0.24 * s + r * 0.85, cy + 0.14 * s
        top = cy - 0.38 * s
        draw.line([x1, y1, x1, top + 0.10 * s], fill=color, width=w)
        draw.line([x2, y2, x2, top], fill=color, width=w)
        draw.polygon(
            [(x1 - w / 2, top + 0.10 * s), (x2 + w / 2, top),
             (x2 + w / 2, top + 0.16 * s), (x1 - w / 2, top + 0.26 * s)],
            fill=color,
        )

    for folder, size in (
        ("mipmap-mdpi", 48), ("mipmap-hdpi", 72), ("mipmap-xhdpi", 96),
        ("mipmap-xxhdpi", 144), ("mipmap-xxxhdpi", 192),
    ):
        out = res / folder
        out.mkdir(parents=True, exist_ok=True)
        img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        d = ImageDraw.Draw(img)
        d.rounded_rectangle([0, 0, size - 1, size - 1],
                            radius=size * 0.22, fill=(10, 26, 18, 255))
        note(d, size / 2, size / 2, size * 0.72, (46, 204, 113, 255))
        img.save(out / "ic_launcher.png")
        fg = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        note(ImageDraw.Draw(fg), size / 2, size / 2, size * 0.55,
             (46, 204, 113, 255))
        fg.save(out / "ic_launcher_foreground.png")
    print("icons generated")


if __name__ == "__main__":
    main()
