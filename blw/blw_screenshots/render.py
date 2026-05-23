"""Render all 60 PNGs for the BLW A/B PPO experiment.

Output layout (consumed by fastlane/upload_ppo.py):
    fastlane/screenshots/treatment_{A,B,C}/<locale>/0[1-5]_<slot>.png
"""

from __future__ import annotations

from pathlib import Path

from blw_screenshots.compose import render_one
from blw_screenshots.headlines import HEADLINES, LOCALES, SLOTS, SLOT_PNG, TREATMENTS

ROOT = Path(__file__).resolve().parent.parent
SOURCE_DIR = ROOT / "blw_screens"
OUT_DIR = ROOT / "fastlane" / "screenshots"


def main():
    total = len(TREATMENTS) * len(LOCALES) * len(SLOTS)
    count = 0
    for treatment in TREATMENTS:
        for locale in LOCALES:
            folder = OUT_DIR / f"treatment_{treatment}" / locale
            folder.mkdir(parents=True, exist_ok=True)
            for slot_idx, slot in enumerate(SLOTS):
                headline = HEADLINES[treatment][locale][slot_idx]
                src = SOURCE_DIR / SLOT_PNG[slot]
                out = folder / f"{slot_idx + 1:02d}_{slot}.png"
                render_one(headline, src, out, slot_index=slot_idx)
                count += 1
                print(f"[{count}/{total}] {treatment} | {locale} | {out.name}")
    print(f"\nDone — {total} PNGs in {OUT_DIR}")


if __name__ == "__main__":
    main()
