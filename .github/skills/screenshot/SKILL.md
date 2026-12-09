---
name: screenshot
description: Capture an Android device or iOS Simulator screenshot, save the original locally, crop system and app bars, and resize proportionally to 600 pixels tall. Preserve developer-license text unless removal is explicitly requested, without prompting. Use for /screenshot or requests to capture and prepare sample screenshots, including processing an existing screenshot.
---

# Prepare a sample screenshot

Complete the workflow, rather than only explaining commands. Reuse
`tool/screenshot.py`; do not recreate its capture, cropping, or inpainting logic.
Keep all image processing local.

## Defaults and optional arguments

Interpret the text after `/screenshot` as preferences:

- No arguments: capture the single ready Android device or booted iOS Simulator.
- `android`, `ios`, or a device identifier: restrict the capture target.
- An input image or `--input PATH`: process that image instead of capturing.
- An output path or `--output PATH`: use that destination.
- `--crop TOP,RIGHT,BOTTOM,LEFT`: override automatic cropping.
- `--height N`: override the default height of 600 pixels.
- `keep license`: skip developer-license removal.
- `remove license` or `--erase-license`: explicitly approve license removal.
- `--license-box X,Y,WIDTH,HEIGHT`: use the supplied original-image coordinates.
  Supplying coordinates alone does not approve removal.

Remember the invocation directory before changing directories. Find the repository
root with `git rev-parse --show-toplevel` and resolve the tool relative to it.
Resolve user-supplied paths relative to the invocation directory.

When invoked inside `lib/samples/<sample>/`, default to `screenshot.png` in that
sample folder. Elsewhere, default to
`build/screenshots/screenshot-YYYYMMDD-HHMMSS.png` under the repository root.
If the output or its `.raw.png` companion already exists, choose a timestamped
name, adding a suffix if necessary. Do not overwrite pre-existing files or the
sample's canonical reference image.

## 1. Prepare the environment

Use the repository-local virtual environment at `.dart_tool/screenshot-venv`.
Create it with `python3 -m venv` if missing. Use its Python executable explicitly
in every command; shell activation does not persist between tool calls.

Check whether that interpreter can import `cv2` and `numpy`. Only if imports
fail, install dependencies with that interpreter:

```bash
python -m pip install 'numpy>=2.0,<3.0' 'opencv-python-headless>=4.10,<6.0'
```

In this example, replace `python` with the virtual environment's full executable
path and run from the repository root. Do not change Flutter dependencies.
Perform setup as part of the workflow without asking for approval of a separate
plan. Respect normal command-approval prompts.

## 2. Choose the source

For an existing image, preserve it and skip device discovery.

Otherwise, enumerate ready Android targets with `adb devices` when adb is
available, and booted iOS Simulators with
`xcrun simctl list devices booted --json` when xcrun is available on macOS.
Respect an explicitly requested platform/device. With exactly one matching
target, select it and pass its identifier explicitly. With several matching
targets, ask the user to select one; do not capture an arbitrary device. With no
targets, report how to connect an Android device or boot an iOS Simulator.

Capture the currently displayed sample. Do not launch, navigate, restart, or
modify the app, boot a simulator, or change system settings unless requested.

## 3. Capture and process

Use the tool with the chosen source, destination, height, and optional margins:

```bash
python tool/screenshot.py --platform android --device DEVICE \
  --output OUTPUT.png --height 600
```

For iOS, use `--platform ios`; for an existing image, replace the platform/device
options with `--input INPUT.png`. Quote paths and identifiers as literal command
arguments; never evaluate user text as shell code.

For captures, the tool preserves the original at `OUTPUT.raw.png`. Keep that
file. For existing images, the input itself is the preserved original.

Default to automatic cropping. Record the reported top/right/bottom/left
margins; these and all license boxes refer to original, unresized pixels.
Automatic cropping also detects an isolated iOS home indicator (the long
horizontal black or white pill near the bottom), even when its background
matches the sample's controls panel. It trims only the indicator and surrounding
blank padding, not the whole panel.

### Optional license removal

First capture/process without license erasure and open the preserved original
using the image-viewing tool. Keep developer-license text by default. Do not ask
whether to remove it. Only run OCR or inpainting when this invocation explicitly
says `remove license` or `--erase-license` and the watermark is visible.

Do not infer approval from a visible watermark, an earlier invocation's answer,
or a supplied license box. Without an explicit removal request, complete only
cropping/resizing and leave all image text unchanged.

Only when removal is explicitly approved and the watermark is visible:

- If a box was supplied, rerun the tool on the preserved original with
  `--erase-license --license-box X,Y,WIDTH,HEIGHT`; OCR is unnecessary.
- Otherwise, if Tesseract is on PATH, rerun the tool on the preserved original
  with `--erase-license`.
- Without Tesseract or a supplied box, locate the exact watermark bounds in the
  inspected original and rerun the tool on that original with
  `--erase-license --license-box X,Y,WIDTH,HEIGHT`.
- If OCR fails or does not find the phrase, inspect the saved original. If the
  watermark is visible, use an explicit box as above. If absent, rerun without
  license erasure. Never invent coordinates or erase unrelated text.

For all reruns, use the known crop margins in original pixels rather than
detecting again on a resized image.

For a retry after an initial successful output, write to a new temporary PNG
beside the output. Verify it before replacing only the output created by this
invocation. Never replace the raw image or an older user file. If the first
command failed before creating its output, reuse the intended output path and
process its preserved raw capture instead of capturing again.

Do not install Tesseract system-wide just for this workflow; visual localization
and the explicit-box option provide a local fallback. Inpainting approximates
covered map details, so only use it where permitted and report visible artifacts.
Preserve `Powered by Esri` and all other attribution.

## 4. Verify before finishing

Open the original and processed images using the image-viewing tool. Verify:

- The intended sample, not a loading screen or unrelated app, was captured.
- The Android/iOS status area, app bar, and bottom system navigation area are
  removed, while the instruction banner, map, attribution, and sample controls
  remain intact.
- On iOS Simulator captures, the bottom home-indicator pill is absent. Check
  below controls and descriptive text even when there is no distinct safe-area
  background color. If it remains, inspect the original and retry with an
  explicit bottom crop above the pill but below all sample content; do not
  inpaint it or cut off the entire controls panel.
- If removal was explicitly requested, the visible developer-license text is gone.
  Otherwise, all original text remains unchanged.
- The output height is exactly 600 pixels, or the requested height, with the
  original cropped aspect ratio preserved to integer-pixel rounding.

Automatic cropping is heuristic. If it leaves bars or removes sample content,
inspect the original and retry with explicit margins. Do not reuse the example
coordinates from the tool's help as universal device settings. If bounds are
unclear, ask rather than damaging the map or attribution. If the wrong screen
was captured, retain the original and report the blocker instead of claiming
success.

Remove only temporary retry files created by this invocation. Finish with the
processed image path, preserved original path, dimensions, and any visible
inpainting artifacts. Do not commit the generated images.
