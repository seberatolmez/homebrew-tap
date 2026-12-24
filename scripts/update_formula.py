#!/usr/bin/env python3
"""Point Formula/untypo.rb at a release: update_formula.py v1.2.3 SHA256SUMS.txt"""

import re
import sys

FORMULA = "Formula/untypo.rb"
ASSETS = 4


def main() -> None:
    tag, sums_path = sys.argv[1:]
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        sys.exit(f"unexpected release tag: {tag!r}")

    sums = {}
    with open(sums_path, encoding="utf-8") as fh:
        for line in fh:
            digest, name = line.split()
            if not re.fullmatch(r"[0-9a-f]{64}", digest):
                sys.exit(f"bad checksum for {name}")
            sums[name.lstrip("*")] = digest

    with open(FORMULA, encoding="utf-8") as fh:
        text = fh.read()
    text, count = re.subn(
        r'(/releases/download/)v[\d.]+/(untypo-[\w-]+)("\s+sha256 ")[0-9a-f]{64}',
        lambda m: f"{m[1]}{tag}/{m[2]}{m[3]}{sums[m[2]]}",
        text,
    )
    if count != ASSETS:
        sys.exit(f"expected {ASSETS} downloads in {FORMULA}, found {count}")
    with open(FORMULA, "w", encoding="utf-8", newline="\n") as fh:
        fh.write(text)


main()
