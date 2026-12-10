r"""Capture and prepare sample screenshots without changing the raw image.

Setup (from the repository root):
    python3 -m venv .dart_tool/screenshot-venv
    .dart_tool/screenshot-venv/bin/python -m pip install \
        'numpy>=2.0,<3.0' 'opencv-python-headless>=4.10,<6.0'

Examples (use the virtual environment's Python):
    python tool/screenshot.py --platform android --output build/sample.png
    python tool/screenshot.py --platform ios --device booted \
        --output build/sample.png
    python tool/screenshot.py --input screenshot.png --output build/sample.png \
        --crop 258,0,135,0

Android requires adb; iOS Simulator requires Xcode's xcrun. Launch the desired
sample and wait for rendering before capturing. Automatic cropping is a
best-effort flat-color bar and home-indicator detector; review its reported
margins and the result.
Use --crop for transparent bars or content with a similar background.

Crop margins use ORIGINAL image pixels. Developer-license text and attribution
are preserved.
"""

import argparse
import subprocess
import sys
import tempfile
from pathlib import Path


def integers(value, count):
    """Parse comma-separated pixel values for argparse."""
    try:
        values = tuple(int(part) for part in value.split(","))
    except ValueError as error:
        raise argparse.ArgumentTypeError(
            "Expected comma-separated integers."
        ) from error
    if len(values) != count or any(number < 0 for number in values):
        raise argparse.ArgumentTypeError(f"Expected {count} nonnegative integers.")
    return values


def parser():
    """Build the command-line interface."""
    result = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    source = result.add_mutually_exclusive_group(required=True)
    source.add_argument("--platform", choices=("android", "ios"))
    source.add_argument("--input", type=Path, help="Process an existing image.")
    result.add_argument("--device", help="adb serial or iOS Simulator UDID/booted.")
    result.add_argument("--output", required=True, type=Path, help="New output PNG.")
    result.add_argument(
        "--height", type=int, default=600, help="Output height (default: 600)."
    )
    result.add_argument(
        "--crop",
        type=lambda value: integers(value, 4),
        metavar="TOP,RIGHT,BOTTOM,LEFT",
        help="Override automatic cropping; 0,0,0,0 disables cropping.",
    )
    return result


def run(command):
    """Run a bounded external command without a shell."""
    try:
        result = subprocess.run(command, capture_output=True, timeout=60, check=False)
    except FileNotFoundError as error:
        raise ValueError(f"Required executable not found: {command[0]}") from error
    except subprocess.TimeoutExpired as error:
        raise ValueError(f"Command timed out: {command[0]}") from error
    if result.returncode:
        detail = result.stderr.decode(errors="replace").strip()
        raise ValueError(f"{command[0]} failed: {detail or result.returncode}")
    return result.stdout


def capture(platform, device):
    """Capture a selected Android device or iOS Simulator as PNG bytes."""
    if platform == "android":
        if not device:
            lines = run(["adb", "devices"]).decode().splitlines()[1:]
            devices = [
                parts[0]
                for line in lines
                if len(parts := line.split()) >= 2 and parts[1] == "device"
            ]
            if len(devices) != 1:
                raise ValueError("Expected one ready Android device; pass --device.")
            device = devices[0]
        return run(["adb", "-s", device, "exec-out", "screencap", "-p"])
    with tempfile.TemporaryDirectory(prefix="sample-screenshot-") as directory:
        path = Path(directory) / "capture.png"
        run(["xcrun", "simctl", "io", device or "booted", "screenshot", str(path)])
        return path.read_bytes()


def flat_band(image, reverse=False):
    """Find a conservative contiguous, flat-color band touching an image edge."""
    import numpy as np

    height, width = image.shape[:2]
    rows = image[::-1] if reverse else image
    limit = max(1, int(height * (0.09 if reverse else 0.22)))
    strip = max(1, int(width * 0.025))
    colors = np.median(rows[:limit, :strip].astype(float), axis=1)
    background = colors[0]
    for index, color in enumerate(colors):
        if np.max(np.abs(color - background)) > 6:
            break
        matching = np.max(np.abs(rows[index].astype(float) - background), axis=1)
        if np.mean(matching < 18) < 0.45:
            break
    else:
        return 0
    minimum = max(2, int(height * (0.01 if reverse else 0.025)))
    return index if index >= minimum else 0


def home_indicator_margin(image):
    """Find an isolated home indicator without trimming a shared controls panel."""
    import cv2
    import numpy as np

    height, width = image.shape[:2]
    start = int(height * 0.94)
    background = np.median(image[-1], axis=0)
    difference = np.max(np.abs(image[start:].astype(float) - background), axis=2)
    count, _, stats, _ = cv2.connectedComponentsWithStats(
        (difference > 40).astype(np.uint8)
    )
    for x, y, bar_width, bar_height, area in stats[1:count]:
        gap = height - (start + y + bar_height)
        if not (
            0.2 * width <= bar_width <= 0.45 * width
            and max(2, 0.002 * height) <= bar_height <= 0.012 * height
            and abs(x + bar_width / 2 - width / 2) <= width * 0.02
            and 0.004 * height <= gap <= 0.025 * height
            and area >= bar_width * bar_height * 0.75
        ):
            continue
        # Trim symmetric padding only when it contains no controls or attribution.
        boundary = start + y - gap
        if boundary < start:
            continue
        surrounding = difference[boundary - start:] > 18
        bar_top = start + y - boundary
        surrounding[bar_top : bar_top + bar_height, x : x + bar_width] = False
        if not surrounding.any():
            return height - boundary
    return 0


def detect_crop(image):
    """Return margins for system/app bars, including an isolated home indicator."""
    top = flat_band(image)
    # Some devices use a differently colored status bar above the app bar.
    if 0 < top < image.shape[0] * 0.06:
        extra = flat_band(image[top:])
        if extra and top + extra <= image.shape[0] * 0.22:
            top += extra
    bottom = max(flat_band(image, reverse=True), home_indicator_margin(image))
    return top, 0, bottom, 0


def process(image, margins, height):
    """Crop and resize proportionally."""
    import cv2

    top, right, bottom, left = margins
    source_height, source_width = image.shape[:2]
    if (
        min(margins) < 0
        or top + bottom >= source_height
        or left + right >= source_width
    ):
        raise ValueError("Crop margins must leave a nonempty image.")
    if height <= 0:
        raise ValueError("Output height must be positive.")
    cropped = image[top : source_height - bottom, left : source_width - right]
    width = max(1, round(cropped.shape[1] * height / cropped.shape[0]))
    interpolation = cv2.INTER_AREA if height < cropped.shape[0] else cv2.INTER_CUBIC
    return cv2.resize(cropped, (width, height), interpolation=interpolation)


def save_new(path, data):
    """Never silently overwrite captures or existing sample images."""
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("xb") as destination:
        destination.write(data)


def execute(options):
    """Execute the capture/processing workflow, preserving the source image."""
    import cv2
    import numpy as np

    output = options.output
    raw = output.with_name(f"{output.stem}.raw.png")
    if output.suffix.lower() != ".png":
        raise ValueError("--output must have a .png extension.")
    if output.exists() or (options.platform and raw.exists()):
        raise ValueError(
            "Output or raw capture already exists; choose a new output name."
        )
    if options.input:
        data = options.input.read_bytes()
    else:
        data = capture(options.platform, options.device)
    if not data:
        raise ValueError("The source image is empty.")
    image = cv2.imdecode(np.frombuffer(data, dtype=np.uint8), cv2.IMREAD_COLOR)
    if image is None:
        raise ValueError("The source is not a readable image.")
    if options.platform:
        save_new(raw, data)
        print(f"Raw capture: {raw}")
    margins = options.crop if options.crop is not None else detect_crop(image)
    print(f"Crop TOP,RIGHT,BOTTOM,LEFT: {','.join(map(str, margins))}")
    if options.crop is None:
        print(
            "Automatic crop is best-effort; review the output or override with --crop.",
            file=sys.stderr,
        )
    result = process(image, margins, options.height)
    success, encoded = cv2.imencode(".png", result)
    if not success:
        raise ValueError("Could not encode the processed PNG.")
    save_new(output, encoded.tobytes())
    print(f"Saved: {output} ({result.shape[1]} x {result.shape[0]})")


def main(arguments=None):
    """Parse options and return a nonzero status on actionable failures."""
    arguments_parser = parser()
    options = arguments_parser.parse_args(arguments)
    if options.height <= 0:
        arguments_parser.error("--height must be positive.")
    if options.device and options.input:
        arguments_parser.error("--device requires --platform.")
    try:
        execute(options)
    except ImportError:
        print(
            "Missing image dependencies. With your virtual environment's Python, "
            "run: python -m pip install "
            "'numpy>=2.0,<3.0' 'opencv-python-headless>=4.10,<6.0'",
            file=sys.stderr,
        )
        return 1
    except (OSError, ValueError) as error:
        print(f"Error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
