# ZTR Repo

Free jailbreak tweaks by **taym** (ZTR). This repository is both:

1. **A Sileo/Zebra source** — the flat APT repo at the root (`Release`,
   `Packages`, `debs/`). Host it on GitHub Pages and add
   `https://<username>.github.io/<repo>/` in Sileo.
2. **The tweak source code** — under `tweak/`.

## ZNotch 1.0.0

A free fake notch for home-button iPhones on iOS 15+ — made for an
iPhone 6s Plus. Black notch overlay at the top centre (Home Screen,
Lock Screen and over apps), with a camera dot, speaker slit and the
time inside the notch. Touches pass straight through. It hides itself
in landscape.

Settings → **ZNotch**: enable/disable, time, camera, speaker, width,
height, corner radius. Changes apply live, no respring.

Packages:

| Jailbreak | File |
|---|---|
| Rootless (Dopamine, palera1n rootless) | `com.ztr.znotch_1.0.0_iphoneos-arm64.deb` |
| Rootful (palera1n rootful, checkra1n) | `com.ztr.znotch_1.0.0_iphoneos-arm.deb` |

## Building

On Linux, no Theos/Xcode/SDK needed (plain clang + ld64.lld + .tbd stubs):

```sh
./scripts/build-local.sh
```

That compiles `tweak/ZNotch/Tweak.m` for arm64/iOS 15, ad-hoc signs the
dylib, packages both .debs into `debs/` and regenerates the repo index.

With Theos (macOS/Linux) it also builds the normal way:

```sh
cd tweak/ZNotch
make package FINALPACKAGE=1 THEOS_PACKAGE_SCHEME=rootless   # rootless
make clean package FINALPACKAGE=1                           # rootful
```

## Publishing on GitHub Pages

1. Push this folder to a public GitHub repo.
2. Repo **Settings → Pages → Deploy from a branch → main → / (root)**
   (or use the included Actions workflow, which deploys the same files).
3. Add `https://<username>.github.io/<repo>/` in Sileo/Zebra.

After changing anything in `debs/`, run `./scripts/update-repo.sh`
before pushing, so `Packages` and `Release` match the packages.

Made with love by taym and Muse 💚

## Noto emoji replacement (not included)
Replacing Apple emoji with Google Android Noto emoji is not shipped in ZEmoji.
Blocker: Noto Color Emoji is CBDT/CBLC format; iOS `AppleColorEmoji` is sbix.
The raw Noto font will not render on iOS. Real route: convert Noto to an
sbix `.ttc` and install it via EmojiFontManager (font overlay tweak), then
select it there. No fake toggle is included until that is built and tested.
