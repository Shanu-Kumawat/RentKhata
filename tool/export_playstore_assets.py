#!/usr/bin/env python3
"""Batch-exports all Google Play Store PNGs from playstore/composer.html using headless Firefox."""

import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
COMPOSER = (ROOT / "playstore" / "composer.html").resolve()
PROFILE = pathlib.Path("/tmp/opencode/ff-playstore-profile")
PROFILE.mkdir(parents=True, exist_ok=True)

SLIDES = [
    ("1", "01_dashboard.png"),
    ("2", "02_electricity.png"),
    ("3", "03_offline_private.png"),
    ("4", "04_whatsapp_upi.png"),
    ("5", "05_reports_cycles.png"),
    ("6", "06_hindi_free.png"),
]


def render(url: str, width: int, height: int, out_path: pathlib.Path) -> None:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    cmd = [
        "firefox",
        "--headless",
        "-no-remote",
        "-profile",
        str(PROFILE),
        f"--window-size={width},{height}",
        f"--screenshot={out_path}",
        url,
    ]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0 or not out_path.exists():
        print(f"FAILED: {out_path}\n{res.stderr}", file=sys.stderr)
        sys.exit(1)
    print(f"OK {out_path.relative_to(ROOT)} ({width}x{height})")


def main() -> None:
    base_url = COMPOSER.as_uri()

    # Export Feature Graphic (1024x500)
    render(f"{base_url}?render=feature", 1024, 500, ROOT / "playstore" / "feature_graphic.png")

    # Export EN & HI 6-card sets (1080x1920)
    for lang in ("en", "hi"):
        for idx, filename in SLIDES:
            out_path = ROOT / "playstore" / lang / filename
            render(f"{base_url}?render={lang}-{idx}", 1080, 1920, out_path)


if __name__ == "__main__":
    main()
