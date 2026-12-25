#!/bin/bash
# Build ZTR tweak .deb packages on Linux with plain clang + ld64.lld.
# No Theos, no Xcode, no iOS SDK: Tweak.m declares what it needs and
# tools/stubs holds .tbd stubs for the system frameworks.
set -euo pipefail
cd "$(dirname "$0")/.."
LD64="$(command -v ld64.lld || ls /usr/lib/llvm-*/bin/ld64.lld | sort -V | tail -1)"
mkdir -p build debs
rm -f debs/*.deb

# ZEmoji Noto 2.0: download converted sbix Google Noto Color Emoji font
# (Noto = OFL; sbix conversion by PoomSmart EmojiFonts) from its GitHub
# release. Fail loudly if unavailable: never package a fake/missing font.
fetch_noto_font() {
  local out="build/noto-emoji.ttc"
  if [ -s "$out" ] && [ "$(head -c4 "$out")" = "ttcf" ]; then echo "Noto font cached"; return 0; fi
  python3 - "$out" <<'PYEOF'
import json, sys, urllib.request
out = sys.argv[1]
req = urllib.request.Request("https://api.github.com/repos/PoomSmart/EmojiFonts/releases/latest",
                             headers={"User-Agent": "ztr-repo-build", "Accept": "application/vnd.github+json"})
rel = json.load(urllib.request.urlopen(req, timeout=60))
asset = next((a for a in rel.get("assets", []) if a["name"] == "noto-emoji.ttc"), None)
if not asset:
    sys.exit("noto-emoji.ttc asset not found in EmojiFonts latest release")
print("Downloading", asset["name"], asset["size"], "bytes from", rel.get("tag_name"))
data = urllib.request.urlopen(urllib.request.Request(asset["browser_download_url"],
                               headers={"User-Agent": "ztr-repo-build"}), timeout=300).read()
if len(data) < 1000000 or data[:4] != b"ttcf":
    sys.exit("Downloaded Noto font failed validation (size/magic)")
open(out, "wb").write(data)
print("Noto font OK:", len(data), "bytes")
PYEOF
}
fetch_noto_font

build_tweak() { # $1 = tweak name (folder under tweak/)
  local name="$1"
  local pkg version
  pkg="$(awk -F': ' '/^Package:/{print $2}' "tweak/$name/control")"
  version="$(awk -F': ' '/^Version:/{print $2}' "tweak/$name/control")"
  clang -target arm64-apple-ios15.0 -fobjc-arc -fobjc-exceptions -O2 -Wall \
    -c "tweak/$name/Tweak.m" -o "build/$name.o"
  "$LD64" -dylib -arch arm64 -adhoc_codesign \
    -platform_version ios 15.0.0 15.6.0 \
    -install_name "$name.dylib" -o "build/$name.dylib" "build/$name.o" \
    -F tools/stubs -framework UIKit -framework Foundation \
    -framework QuartzCore -framework CoreFoundation \
    -L tools/stubs -lobjc -lSystem
  chmod 755 "build/$name.dylib"
  echo "Built build/$name.dylib ($pkg $version)"

  package() { # $1 = arch, $2 = prefix (var/jb/ or empty)
    local arch="$1" prefix="$2" root="build/pkg-$name-$1"
    rm -rf "$root"
    mkdir -p "$root/DEBIAN" \
      "$root/${prefix}Library/MobileSubstrate/DynamicLibraries" \
      "$root/${prefix}Library/PreferenceLoader/Preferences"
    cp "build/$name.dylib" "$root/${prefix}Library/MobileSubstrate/DynamicLibraries/"
    cp "tweak/$name/$name.plist" "$root/${prefix}Library/MobileSubstrate/DynamicLibraries/"
    cp "tweak/$name/layout/Library/PreferenceLoader/Preferences/$name.plist" \
       "$root/${prefix}Library/PreferenceLoader/Preferences/"
    if [ "$name" = "ZEmoji" ]; then
      # EmojiFontManager font bundle (beta, inactive until user selects it)
      mkdir -p "$root/${prefix}Library/Themes/EmojiFontManager/ZEmojiNoto.font"
      cp "build/noto-emoji.ttc" \
         "$root/${prefix}Library/Themes/EmojiFontManager/ZEmojiNoto.font/AppleColorEmoji@2x.ttc"
    fi
    sed "s/^Architecture:.*/Architecture: $arch/" "tweak/$name/control" > "$root/DEBIAN/control"
    find "$root" -type d -exec chmod 0755 {} + -exec chmod g-s {} +
    find "$root" -type f -exec chmod 0644 {} +
    chmod 0755 "$root/${prefix}Library/MobileSubstrate/DynamicLibraries/$name.dylib"
    dpkg-deb --root-owner-group -Zxz -b "$root" "debs/${pkg}_${version}_${arch}.deb"
  }
  package iphoneos-arm64 "var/jb/"   # rootless (Dopamine / palera1n rootless)
  package iphoneos-arm ""            # rootful  (palera1n rootful / checkra1n)
}

build_tweak ZNotch
build_tweak ZIsland
build_tweak ZGlass
build_tweak ZVolume
build_tweak ZLock
build_tweak ZFace
build_tweak ZStandBy
build_tweak ZPill
build_tweak ZCall
build_tweak ZVersion
build_tweak ZBox
build_tweak ZEmoji
build_tweak ZCallRecord
build_tweak ZFlashText
build_tweak ZBattery
build_tweak ZCast
build_tweak ZCarPlay
build_tweak ZWeight
build_tweak Zholdcus
bash scripts/update-repo.sh
echo "Done. Packages in debs/, repo index regenerated."
