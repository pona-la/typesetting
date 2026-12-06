#!/usr/bin/env python3
"""Set a PDF's initial facing-page view with a small incremental update.

Requires qpdf to read the existing PDF catalog and trailer safely. The original
PDF bytes stay intact; only a replacement catalog and cross-reference are added.
"""

import argparse
from pathlib import Path
import re
import subprocess


LAYOUT = b"/TwoColumnRight"


def show_object(path: Path, object_id: str) -> bytes:
    return subprocess.check_output(
        ["qpdf", f"--show-object={object_id}", str(path)], stderr=subprocess.PIPE
    ).strip()


def set_page_layout(path: Path) -> None:
    trailer = show_object(path, "trailer")
    root = re.search(rb"/Root\s+(\d+)\s+(\d+)\s+R\b", trailer)
    if root is None or not trailer.startswith(b"<<") or not trailer.endswith(b">>"):
        raise ValueError("qpdf did not return a usable PDF trailer")

    number, generation = (int(part) for part in root.groups())
    catalog = show_object(path, f"{number},{generation}")
    if not catalog.startswith(b"<<") or not catalog.endswith(b">>"):
        raise ValueError("qpdf did not return a usable PDF catalog")

    layout = re.search(rb"/PageLayout\s+/[A-Za-z]+", catalog)
    if layout is not None:
        if layout.group() == b"/PageLayout " + LAYOUT:
            return
        catalog = catalog[: layout.start()] + b"/PageLayout " + LAYOUT + catalog[layout.end() :]
    else:
        catalog = catalog[:-2] + b" /PageLayout " + LAYOUT + b" >>"

    with path.open("r+b") as pdf:
        pdf.seek(0, 2)
        end = pdf.tell()
        pdf.seek(max(0, end - 4096))
        tail = pdf.read()
        matches = list(re.finditer(rb"startxref\s+(\d+)\s+%%EOF\s*", tail))
        if not matches:
            raise ValueError("could not locate the PDF's final cross-reference")
        previous_xref = int(matches[-1].group(1))

        # The new trailer points to the previous revision. Its old /Prev and
        # /XRefStm offsets are specific to that revision, so remove them here.
        trailer = re.sub(rb"\s+/(?:Prev|XRefStm)\s+\d+", b"", trailer)
        trailer = trailer[:-2] + f" /Prev {previous_xref} >>".encode()

        pdf.seek(0, 2)
        pdf.write(b"\n")
        object_offset = pdf.tell()
        pdf.write(f"{number} {generation} obj\n".encode())
        pdf.write(catalog + b"\nendobj\n")
        xref_offset = pdf.tell()
        pdf.write(f"xref\n{number} 1\n{object_offset:010d} {generation:05d} n \n".encode())
        pdf.write(b"trailer\n" + trailer + b"\n")
        pdf.write(f"startxref\n{xref_offset}\n%%EOF\n".encode())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path)
    set_page_layout(parser.parse_args().pdf)
