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

# ZChat iOS app: native UIKit arm64 executable, no WebView, fake-signed with ldid
# entitlements (platform-application). Installs /Applications/ZChat.app only.
fetch_ldid() {
  local out="build/ldid"
  if [ -x "$out" ]; then echo "ldid cached"; return 0; fi
  curl -fsSL -o "$out" https://github.com/ProcursusTeam/ldid/releases/download/v2.1.5-procursus7/ldid_linux_x86_64
  chmod +x "$out"; "$out" 2>&1 | head -1 || true
}
build_zchat_app() {
  fetch_ldid
  clang -target arm64-apple-ios15.0 -fno-objc-arc -fobjc-exceptions -O2 -Wall \
    -c tweak/ZChatApp/main.m -o build/ZChat.o
  "$LD64" -arch arm64 -adhoc_codesign \
    -platform_version ios 15.0.0 15.6.0 \
    -o build/ZChat build/ZChat.o \
    -F tools/stubs -framework UIKit -framework Foundation \
    -L tools/stubs -lobjc -lSystem
  build/ldid -Stweak/ZChatApp/entitlements.plist build/ZChat
  chmod 755 build/ZChat
  python3 - <<'PYEOF'
import struct,zlib
def png(size,name):
    rows=bytearray()
    for y in range(size):
        rows.append(0)
        for x in range(size):
            r,g,b=48,209,88
            # white Z: top/bottom bars + diagonal
            u,v=x/size,y/size
            if (0.28<u<0.72 and (0.28<v<0.40 or 0.60<v<0.72)) or (0.28<u<0.72 and abs(v-(1-u))<0.07):
                r,g,b=255,255,255
            rows+=bytes((r,g,b))
    def chunk(t,data):
        c=struct.pack('>I',len(data))+t+data
        return c+struct.pack('>I',zlib.crc32(t+data)&0xffffffff)
    data=b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',size,size,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(bytes(rows)))+chunk(b'IEND',b'')
    open('build/'+name,'wb').write(data)
for size,name in [(120,'AppIcon60x60@2x.png'),(180,'AppIcon60x60@3x.png'),(152,'AppIcon76x76@2x.png')]:
    png(size,name)
print('icons ok')
PYEOF
  local version; version="$(awk -F': ' '/^Version:/{print $2}' tweak/ZChatApp/control)"
  package_app() { # $1 arch $2 prefix
    local arch="$1" prefix="$2" root="build/pkg-ZChatApp-$1"
    rm -rf "$root"; mkdir -p "$root/DEBIAN" "$root/${prefix}Applications/ZChat.app"
    cp build/ZChat "$root/${prefix}Applications/ZChat.app/ZChat"
    cp tweak/ZChatApp/Info.plist tweak/ZChatApp/index.html "$root/${prefix}Applications/ZChat.app/"
    cp build/AppIcon*.png "$root/${prefix}Applications/ZChat.app/"
    sed "s/^Architecture:.*/Architecture: $arch/" tweak/ZChatApp/control > "$root/DEBIAN/control"
    printf '#!/bin/sh\nchmod 755 /%sApplications/ZChat.app/ZChat 2>/dev/null || true\nuicache -p /%sApplications/ZChat.app 2>/dev/null || uicache -a 2>/dev/null || true\nexit 0\n' "$prefix" "$prefix" > "$root/DEBIAN/postinst"
    printf '#!/bin/sh\nuicache -u /%sApplications/ZChat.app 2>/dev/null || uicache 2>/dev/null || true\nexit 0\n' "$prefix" > "$root/DEBIAN/postrm"
    chmod 755 "$root/DEBIAN/postinst" "$root/DEBIAN/postrm" "$root/${prefix}Applications/ZChat.app/ZChat"
    find "$root" -type d -exec chmod 0755 {} + -exec chmod g-s {} +
    dpkg-deb --root-owner-group -Zxz -b "$root" "debs/com.ztr.zchat_${version}_${arch}.deb"
  }
  package_app iphoneos-arm64 "var/jb/"
  package_app iphoneos-arm ""
  echo "Built ZChat.app $version"
}
build_zchat_app

# ZIconFix rescue app: native UIKit, installs ZIconFix.app only.
build_ziconfix_app() {
  fetch_ldid
  clang -target arm64-apple-ios15.0 -fno-objc-arc -fblocks -fobjc-exceptions -O2 -Wall -Werror \
    -c tweak/ZIconFixApp/main.m -o build/ZIconFix.o
  "$LD64" -arch arm64 -adhoc_codesign \
    -platform_version ios 15.0.0 15.6.0 \
    -o build/ZIconFix build/ZIconFix.o \
    -F tools/stubs -framework UIKit -framework Foundation \
    -L tools/stubs -lobjc -lSystem
  build/ldid -Stweak/ZIconFixApp/entitlements.plist -Icom.ztr.ziconfix build/ZIconFix
  chmod 755 build/ZIconFix
  python3 - <<'PYEOF'
import struct,zlib
def png(size,name):
    rows=bytearray()
    for y in range(size):
        rows.append(0)
        for x in range(size):
            r,g,b=255,69,58
            u,v=x/size,y/size
            if (0.28<u<0.72 and (0.28<v<0.40 or 0.60<v<0.72)) or (0.28<u<0.72 and abs(v-(1-u))<0.07):
                r,g,b=255,255,255
            rows+=bytes((r,g,b))
    def chunk(t,data):
        c=struct.pack('>I',len(data))+t+data
        return c+struct.pack('>I',zlib.crc32(t+data)&0xffffffff)
    data=b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',size,size,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(bytes(rows)))+chunk(b'IEND',b'')
    open('build/'+name,'wb').write(data)
for size,name in [(120,'ZIconFixIcon60@2x.png'),(180,'ZIconFixIcon60@3x.png'),(152,'ZIconFixIcon76@2x.png')]:
    png(size,name)
print('ziconfix icons ok')
PYEOF
  local version; version="$(awk -F': ' '/^Version:/{print $2}' tweak/ZIconFixApp/control)"
  package_ziconfix() {
    local arch="$1" prefix="$2" root="build/pkg-ZIconFixApp-$1"
    rm -rf "$root"; mkdir -p "$root/DEBIAN" "$root/${prefix}Applications/ZIconFix.app"
    cp build/ZIconFix "$root/${prefix}Applications/ZIconFix.app/ZIconFix"
    cp tweak/ZIconFixApp/Info.plist "$root/${prefix}Applications/ZIconFix.app/"
    cp build/ZIconFixIcon60@2x.png "$root/${prefix}Applications/ZIconFix.app/AppIcon60x60@2x.png"
    cp build/ZIconFixIcon60@3x.png "$root/${prefix}Applications/ZIconFix.app/AppIcon60x60@3x.png"
    cp build/ZIconFixIcon76@2x.png "$root/${prefix}Applications/ZIconFix.app/AppIcon76x76@2x.png"
    sed "s/^Architecture:.*/Architecture: $arch/" tweak/ZIconFixApp/control > "$root/DEBIAN/control"
    printf '#!/bin/sh\nchmod 755 /%sApplications/ZIconFix.app/ZIconFix 2>/dev/null || true\nchown -R root:wheel /%sApplications/ZIconFix.app 2>/dev/null || true\nif [ -x /var/jb/usr/bin/uicache ]; then /var/jb/usr/bin/uicache -p /%sApplications/ZIconFix.app 2>/dev/null || true; elif [ -x /usr/bin/uicache ]; then /usr/bin/uicache -p /%sApplications/ZIconFix.app 2>/dev/null || true; fi\nexit 0\n' "$prefix" "$prefix" "$prefix" "$prefix" > "$root/DEBIAN/postinst"
    printf '#!/bin/sh\nif [ -x /var/jb/usr/bin/uicache ]; then /var/jb/usr/bin/uicache -p /%sApplications/ZIconFix.app 2>/dev/null || true; elif [ -x /usr/bin/uicache ]; then /usr/bin/uicache -p /%sApplications/ZIconFix.app 2>/dev/null || true; fi\nexit 0\n' "$prefix" "$prefix" > "$root/DEBIAN/prerm"
    chmod 755 "$root/DEBIAN/postinst" "$root/DEBIAN/prerm" "$root/${prefix}Applications/ZIconFix.app/ZIconFix"
    find "$root" -type d -exec chmod 0755 {} + -exec chmod g-s {} +
    dpkg-deb --root-owner-group -Zxz -b "$root" "debs/com.ztr.ziconfix_${version}_${arch}.deb"
  }
  package_ziconfix iphoneos-arm64 "var/jb/"
  package_ziconfix iphoneos-arm ""
  echo "Built ZIconFix.app $version"
}
build_ziconfix_app
bash scripts/update-repo.sh
echo "Done. Packages in debs/, repo index regenerated."
