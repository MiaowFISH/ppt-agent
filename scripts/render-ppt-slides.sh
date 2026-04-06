#!/usr/bin/env python3

from __future__ import annotations

import shutil
import subprocess
import sys
import tempfile
from pathlib import Path


def fail(message: str, exit_code: int = 1) -> "None":
    print(message, file=sys.stderr)
    raise SystemExit(exit_code)


def require_command(name: str) -> str:
    resolved = shutil.which(name)
    if not resolved:
        fail(f"Missing required command: {name}")
    return resolved


def run_command(args: list[str], error_message: str) -> None:
    result = subprocess.run(args, capture_output=True, text=True)
    if result.returncode == 0:
        return

    details = result.stderr.strip() or result.stdout.strip()
    if details:
        fail(f"{error_message}\n{details}")
    fail(error_message)


def convert_to_pdf(input_path: Path, work_dir: Path, soffice_path: str) -> Path:
    expected_pdf = work_dir / f"{input_path.stem}.pdf"
    before = {path.resolve() for path in work_dir.glob("*.pdf")}

    run_command(
        [
            soffice_path,
            "--headless",
            "--norestore",
            "--nodefault",
            "--nolockcheck",
            "--convert-to",
            "pdf",
            "--outdir",
            str(work_dir),
            str(input_path),
        ],
        f"Failed to render PDF from {input_path.suffix or 'input file'}",
    )

    if expected_pdf.is_file():
        return expected_pdf

    after = [path for path in work_dir.glob("*.pdf") if path.resolve() not in before]
    if len(after) == 1 and after[0].is_file():
        return after[0]

    fail(f"Failed to locate converted PDF for {input_path}")


def sort_rendered_images(paths: list[Path]) -> list[Path]:
    def page_number(path: Path) -> tuple[int, str]:
        suffix = path.stem.rsplit("-", 1)[-1]
        try:
            return (int(suffix), path.name)
        except ValueError:
            return (sys.maxsize, path.name)

    return sorted(paths, key=page_number)


def render_pdf_to_images(pdf_path: Path, output_dir: Path, dpi: int, pdftoppm_path: str) -> int:
    with tempfile.TemporaryDirectory(prefix="ppt-render-") as temp_dir:
        render_prefix = Path(temp_dir) / "render"
        run_command(
            [
                pdftoppm_path,
                "-png",
                "-r",
                str(dpi),
                str(pdf_path),
                str(render_prefix),
            ],
            f"Failed to render slide images from PDF: {pdf_path}",
        )

        rendered_files = sort_rendered_images(list(Path(temp_dir).glob("render-*.png")))
        if not rendered_files:
            fail("No slide images were produced")

        for old_file in output_dir.glob("slide-*.png"):
            old_file.unlink()

        for index, rendered in enumerate(rendered_files, start=1):
            target = output_dir / f"slide-{index:03d}.png"
            rendered.replace(target)

        return len(rendered_files)


def main(argv: list[str]) -> int:
    if len(argv) not in {3, 4}:
        fail(f"Usage: {argv[0]} <input-file> <output-dir> [dpi]", exit_code=1)

    input_path = Path(argv[1]).expanduser().resolve()
    output_dir = Path(argv[2]).expanduser().resolve()

    try:
        dpi = int(argv[3]) if len(argv) == 4 else 220
    except ValueError:
        fail(f"DPI must be an integer: {argv[3]}")

    if dpi <= 0:
        fail(f"DPI must be greater than 0: {dpi}")

    if not input_path.is_file():
        fail(f"Input file not found: {input_path}")

    pdftoppm_path = require_command("pdftoppm")
    output_dir.mkdir(parents=True, exist_ok=True)

    if input_path.suffix.lower() == ".pdf":
        pdf_path = input_path
    else:
        soffice_path = require_command("soffice")
        with tempfile.TemporaryDirectory(prefix="ppt-source-") as temp_dir:
            pdf_path = convert_to_pdf(input_path, Path(temp_dir), soffice_path)
            rendered_count = render_pdf_to_images(pdf_path, output_dir, dpi, pdftoppm_path)
            print(f"Rendered {rendered_count} slide image(s) into {output_dir}")
            return 0

    rendered_count = render_pdf_to_images(pdf_path, output_dir, dpi, pdftoppm_path)
    print(f"Rendered {rendered_count} slide image(s) into {output_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
