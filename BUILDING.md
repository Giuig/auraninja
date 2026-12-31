# Building Auraninja

## Prerequisites

- Flutter SDK 3.41.5 (see `flutter-version` file)
- Android SDK with command-line tools
- JDK 17

## Build

```bash
flutter pub get
flutter build apk --release --split-per-abi
```

Output APKs will be in:
- `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`
- `build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk`
- `build/app/outputs/flutter-apk/app-x86_64-release.apk`

## CI/CD

This project uses a shared GitHub workflow from [ninja_material](https://github.com/Giuig/ninja_material) for building releases.

## Regenerating sounds

Of the 48 files in `assets/sounds/`, `scripts/sounds/` builds 38 from recordings and synthesizes
10 directly from the manifest. Nothing in the sound files is edited by hand.

Requirements: Python 3.11+, `pip install -r scripts/sounds/requirements.txt`, and an ffmpeg with
**libvorbis** (found through the `FFMPEG` environment variable, then `PATH`, then
`C:\yt-dlp\ffmpeg.exe`; the build stops if libvorbis is missing, it never falls back to ffmpeg's
native Vorbis encoder).

```bash
# Rebuild everything into assets/sounds + scripts/sounds/levels.json (several minutes)
python scripts/sounds/build.py

# Rebuild a few sounds into a scratch folder, then check them
python scripts/sounds/build.py --only white-noise,fire,alpha-8hz --out /tmp/sounds
python scripts/sounds/check.py /tmp/sounds

# Check the shipped assets against scripts/sounds/levels.json (exit code 1 on any failure)
python scripts/sounds/check.py

# Measure today's assets against the targets without a levels.json (expected to fail)
python scripts/sounds/check.py --against-today

# Unit tests (need ffmpeg; they generate their own fixtures)
python -m pytest scripts/sounds/tests
```

How it works:

- `scripts/sounds/sounds.toml` has one row per asset: source, loudness rule, Vorbis quality `q`,
  loop points. Originals come from [Moodist](https://github.com/remvze/moodist) at the commit pinned
  in the file and are verified by sha256. They are never committed: they are downloaded into
  `build/sound_src/` (gitignored), or taken from a folder given with `--src-dir` (files named
  `<category>__<name>.<ext>`, e.g. `nature__fire.mp3`). The four noise colours (brown, green, pink,
  white) and the six binaural beats are generated, not recorded.
- Recordings are resampled to 44.1 kHz, trimmed or cut at the specified loop points, capped at
  90 s and crossfaded. Synthesized sounds are periodic 10 s loops at 44.1 kHz and skip those steps.
  Both paths then use the same levelling stage: -20 LUFS integrated (binaural beats -24), or, for the five
  transient sounds (fire, office, keyboard, typewriter, clock), from the median short-term loudness
  of their steady body. The build is closed-loop: it encodes with libvorbis, decodes with ffmpeg and
  measures the decoded file (loudness within the half tolerance, true peak at or below -1 dBTP),
  adjusting gain and ceiling until both hold (at most 8 iterations, otherwise the build fails).
- `levels.json` records what was built (loudness, true peak, length, size, sha256, ffmpeg and
  libvorbis versions). `check.py` decodes every shipped file and fails on gaps, loop seams, loudness
  more than 0.5 LU from target, true peak above -1 dBTP, binaural channel separation under 40 dB, a
  wrong length, a file that no longer matches `levels.json`, or a sounds total over 16,000,000 bytes.
- Mono files are measured as if played on both channels (this matches the web player and SoLoud on
  Android, see `scripts/sounds/lib/measure.py`).
- The Python tests are local only: CI does not run Python.

### Checking the stereo assignment

`alpha-8hz.ogg` should have a 200 Hz peak on the left and 208 Hz on the right. Swapping them
preserves both the 8 Hz difference and the separation score. When checking a stereo export,
compare the peak in **each channel** with `left_hz` and `right_hz` in `scripts/sounds/sounds.toml`.

<details>
<summary>Export the expected carriers for all six pairs as Turtle</summary>

Run this Python 3.11+ example from the repository root. It reads only the manifest and prints
[SSTIM](https://w3id.org/sstim/exposure) triples for normal stereo headphone routing. Save the
output in the repository root so the relative asset links resolve.

```python
from pathlib import Path
import tomllib
from urllib.parse import quote

manifest = tomllib.loads(Path("scripts/sounds/sounds.toml").read_text(encoding="utf-8"))
print("@prefix ex: <https://w3id.org/sstim/exposure#> .")
print("@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .")
print("@prefix dct: <http://purl.org/dc/terms/> .")
for row in manifest["sound"]:
    if row["source"] != "synth:binaural":
        continue
    asset = quote(row["asset"])
    for side in ("left", "right"):
        hz = row["synth"][side + "_hz"]
        print(f'''<{asset}#{side}> a ex:StimulusChannel ;
    dct:isPartOf <{asset}> ; rdfs:label "{side}" ;
    ex:hasBodyPlacement ex:placementEar{side.title()} ;
    ex:hasCarrierFrequencyHz {hz:.1f} ;
    ex:deliveryMedium ex:mediumAirConductedSound ;
    ex:perceivedModality ex:modalityAuditory .''')
```

</details>
