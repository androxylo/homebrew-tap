#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Bump a binary formula in place: the version line, every release URL, and the
sha256 that follows each url line, using hashes from the release SHA256SUMS.

Usage: bump_formula.py Formula/<name>.rb SHA256SUMS <version>
"""
import pathlib
import re
import sys


def main() -> int:
    formula = pathlib.Path(sys.argv[1])
    sums_path = pathlib.Path(sys.argv[2])
    ver = sys.argv[3].removeprefix("v")
    if not re.fullmatch(r"\d+\.\d+\.\d+", ver):
        sys.exit(f"refusing non-release version {ver!r}")

    sums = {}
    for line in sums_path.read_text(encoding="utf-8").splitlines():
        parts = line.split()
        if len(parts) == 2:
            sums[parts[1].lstrip("*")] = parts[0]

    src = formula.read_text(encoding="utf-8")
    src = re.sub(r'^(\s*version )"[^"]+"', rf'\g<1>"{ver}"', src, count=1, flags=re.M)
    src = re.sub(r"/releases/download/v\d[^/]*/", f"/releases/download/v{ver}/", src)
    src = re.sub(r"-v\d+\.\d+\.\d+(?=-)", f"-v{ver}", src)

    missing = []

    def fix(m: re.Match) -> str:
        url, indent = m.group(1), m.group(2)
        name = url.rsplit("/", 1)[1]
        if name not in sums:
            missing.append(name)
            return m.group(0)
        return f'url "{url}"\n{indent}sha256 "{sums[name]}"'

    src = re.sub(r'url "([^"]+)"\n(\s*)sha256 "[0-9a-f]{64}"', fix, src)
    if missing:
        sys.exit("no checksum in SHA256SUMS for: " + ", ".join(missing))
    formula.write_text(src, encoding="utf-8", newline="\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
