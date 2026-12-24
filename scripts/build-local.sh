#!/bin/bash
# Build ZNotch .deb packages on Linux with plain clang + ld64.lld.
# No Theos, no Xcode, no iOS SDK: Tweak.m declares what it needs and
# tools/stubs holds .tbd stubs for the system frameworks.
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION=1.0.1
LD64="$(command -v ld64.lld || ls /usr/lib/llvm-*/bin/ld64.lld | sort -V | tail -1)"
mkdir -p build debs

clang -target arm64-apple-ios15.0 -fobjc-arc -fobjc-exceptions -O2 -Wall \
  -c tweak/ZNotch/Tweak.m -o build/ZNotch.o
"$LD64" -dylib -arch arm64 -adhoc_codesign \
  -platform_version ios 15.0.0 15.6.0 \
  -install_name ZNotch.dylib -o build/ZNotch.dylib build/ZNotch.o \
  -F tools/stubs -framework UIKit -framework Foundation \
  -framework QuartzCore -framework CoreFoundation \
  -L tools/stubs -lobjc -lSystem
chmod 755 build/ZNotch.dylib
echo "Built build/ZNotch.dylib"

package() { # $1 = arch, $2 = prefix (var/jb/ or empty)
  local arch="$1" prefix="$2" root="build/pkg-$1"
  rm -rf "$root"
  mkdir -p "$root/DEBIAN" \
    "$root/${prefix}Library/MobileSubstrate/DynamicLibraries" \
    "$root/${prefix}Library/PreferenceLoader/Preferences"
  cp build/ZNotch.dylib "$root/${prefix}Library/MobileSubstrate/DynamicLibraries/"
  cp tweak/ZNotch/ZNotch.plist "$root/${prefix}Library/MobileSubstrate/DynamicLibraries/"
  cp tweak/ZNotch/layout/Library/PreferenceLoader/Preferences/ZNotch.plist \
     "$root/${prefix}Library/PreferenceLoader/Preferences/"
  sed "s/^Architecture:.*/Architecture: $arch/" tweak/ZNotch/control > "$root/DEBIAN/control"
  find "$root" -type d -exec chmod 0755 {} + -exec chmod g-s {} +
  find "$root" -type f -exec chmod 0644 {} +
  chmod 0755 "$root/${prefix}Library/MobileSubstrate/DynamicLibraries/ZNotch.dylib"
  dpkg-deb --root-owner-group -Zxz -b "$root" "debs/com.ztr.znotch_${VERSION}_${arch}.deb"
}
package iphoneos-arm64 "var/jb/"   # rootless (Dopamine / palera1n rootless)
package iphoneos-arm ""            # rootful  (palera1n rootful / checkra1n)
bash scripts/update-repo.sh
echo "Done. Packages in debs/, repo index regenerated."
