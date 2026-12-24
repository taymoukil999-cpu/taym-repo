#!/bin/bash
# Regenerate the flat APT repo index (Packages + Release) from debs/.
set -euo pipefail
cd "$(dirname "$0")/.."
dpkg-scanpackages -m debs /dev/null > Packages 2>/dev/null
gzip -9 -c Packages > Packages.gz
bzip2 -9 -c Packages > Packages.bz2
xz -9 -c Packages > Packages.xz
python3 - <<'PY'
import hashlib, os
files = ["Packages", "Packages.gz", "Packages.bz2", "Packages.xz"]
lines = [
    "Origin: ZTR Repo",
    "Label: ZTR Repo",
    "Suite: stable",
    "Codename: ztr",
    "Version: 1.0",
    "Architectures: iphoneos-arm iphoneos-arm64",
    "Components: main",
    "Description: Free tweaks by taym / ZTR",
]
for algo, label in [("md5", "MD5Sum"), ("sha1", "SHA1"), ("sha256", "SHA256")]:
    lines.append(label + ":")
    for f in files:
        data = open(f, "rb").read()
        lines.append(f" {hashlib.new(algo, data).hexdigest()} {len(data)} {f}")
open("Release", "w").write("\n".join(lines) + "\n")
print("Release written")
PY
