#!/usr/bin/env python3
"""Compare screenshots or equal-size section crops without scaling. Requires Pillow."""
import argparse
import hashlib
import json
from pathlib import Path

from PIL import Image, ImageChops, ImageColor, ImageStat


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("reference", type=Path)
    parser.add_argument("local", type=Path)
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--threshold", type=int, default=16)
    parser.add_argument("--crop", nargs=4, type=int, metavar=("LEFT", "TOP", "RIGHT", "BOTTOM"))
    parser.add_argument("--reference-box", nargs=4, type=int, metavar=("LEFT", "TOP", "RIGHT", "BOTTOM"))
    parser.add_argument("--local-box", nargs=4, type=int, metavar=("LEFT", "TOP", "RIGHT", "BOTTOM"))
    parser.add_argument("--matte", help="Common color for transparent inputs, e.g. '#131314'")
    args = parser.parse_args()
    if not 0 <= args.threshold <= 255:
        parser.error("threshold must be between 0 and 255")
    paired = args.reference_box is not None or args.local_box is not None
    if paired and (args.reference_box is None or args.local_box is None):
        parser.error("section comparison requires both --reference-box and --local-box")
    if paired and args.crop is not None:
        parser.error("--crop cannot be combined with per-image section bounds")
    resolved_out = args.out.resolve()
    for p in (args.reference, args.local):
        if p.resolve() == resolved_out or resolved_out in p.resolve().parents:
            parser.error("input screenshots must be outside the output directory")
    if args.out.exists() and (not args.out.is_dir() or any(args.out.iterdir())):
        parser.error("output must be an empty directory; existing evidence will not be overwritten")
    try:
        matte = ImageColor.getrgb(args.matte) if args.matte else None
        if matte is not None and len(matte) != 3:
            parser.error("matte must be an opaque RGB color")
        imgs = []
        for p in (args.reference, args.local):
            with Image.open(p) as source:
                if getattr(source, "n_frames", 1) > 1:
                    parser.error("animated input requires explicit comparable static frame captures")
                rgba = source.convert("RGBA")
                if rgba.getchannel("A").getextrema()[0] != 255:
                    if matte is None:
                        parser.error("transparent input requires --matte to define the comparison background")
                    rgba = Image.alpha_composite(Image.new("RGBA", rgba.size, (*matte, 255)), rgba)
                imgs.append(rgba.convert("RGB"))
        if not paired and imgs[0].size != imgs[1].size:
            parser.error(f"dimension mismatch: {imgs[0].size} vs {imgs[1].size}; recapture equivalent viewports")
        original_size = imgs[0].size
        original_local_size = imgs[1].size
        boxes = [args.reference_box, args.local_box] if paired else [args.crop, args.crop]
        for i, box in enumerate(boxes):
            if box is not None:
                l, t, r, b = box
                if not (0 <= l < r <= imgs[i].width and 0 <= t < b <= imgs[i].height):
                    parser.error("crop must be nonempty and within its screenshot")
                imgs[i] = imgs[i].crop(tuple(box))
        if imgs[0].size != imgs[1].size:
            parser.error(f"section crop dimension mismatch: {imgs[0].size} vs {imgs[1].size}; no scaling performed")
        ref, local = imgs
        diff = ImageChops.difference(ref, local)
        channel_means = ImageStat.Stat(diff).mean
        red, green, blue = diff.split()
        maximum = ImageChops.lighter(ImageChops.lighter(red, green), blue)
        changed = sum(maximum.histogram()[args.threshold + 1:])
        pixels = ref.width * ref.height
        metrics = {
            "reference": str(args.reference.resolve()),
            "local": str(args.local.resolve()),
            "reference_sha256": hashlib.sha256(args.reference.read_bytes()).hexdigest(),
            "local_sha256": hashlib.sha256(args.local.read_bytes()).hexdigest(),
            "original_size_px": original_size,
            "original_local_size_px": original_local_size,
            "compared_size_px": ref.size,
            "crop_px": args.crop,
            "reference_box_px": args.reference_box,
            "local_box_px": args.local_box,
            "matte": args.matte,
            "mean_absolute_rgb_difference_0_255": sum(channel_means) / 3,
            "changed_pixel_threshold_max_channel": args.threshold,
            "changed_pixel_fraction": changed / pixels,
            "difference_visual_amplification": 4,
            "interpretation": "Raw pixel diagnostics; not a perceptual fidelity score or acceptance verdict.",
        }
        args.out.mkdir(parents=True, exist_ok=True)
        pair = Image.new("RGB", (ref.width * 2, ref.height))
        pair.paste(ref, (0, 0))
        pair.paste(local, (ref.width, 0))
        pair.save(args.out / "side-by-side.png")
        Image.blend(ref, local, 0.5).save(args.out / "overlay.png")
        diff.point(lambda value: min(255, value * 4)).save(args.out / "difference.png")
        (args.out / "metrics.json").write_text(json.dumps(metrics, indent=2) + "\n")
        print(json.dumps(metrics, indent=2))
    except (OSError, ValueError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
