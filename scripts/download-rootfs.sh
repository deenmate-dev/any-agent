#!/usr/bin/env bash
#
# Puts the pinned Any Agent rootfs into the APK as a preloaded asset, so the
# Linux environment installs offline with no download at first launch.
# Run this once before building a release APK/AAB that carries the preload.
#
# Usage:
#   ./scripts/download-rootfs.sh [--arch arm64|x86_64]
#
# The asset is written to app/src/abi/<arch>/assets/rootfs.zip, which the
# build picks up only for that CPU (app/build.gradle.kts sourceSets), so one
# build carries exactly one rootfs. The file is ~400 MB: it is gitignored and
# never committed. The SHA-256 below must match HARDCODED_ROOTFS_SHA256 in
# LocalEnvironmentManager.kt, which verifies the asset again on the phone.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

ARCH="arm64"
while [ $# -gt 0 ]; do
  case "$1" in
    --arch) ARCH="${2:?--arch needs arm64 or x86_64}"; shift 2 ;;
    arm64|x86_64) ARCH="$1"; shift ;;
    *) echo "unknown argument: $1 (usage: download-rootfs.sh [arm64|x86_64])" >&2; exit 2 ;;
  esac
done

case "$ARCH" in
  arm64)
    ASSET="bootrapz_2026-11-19.zip"
    EXPECTED_SHA256="1fbf9c908375184a8c33c1ea6defbe9f74291488efee74f2760a08604a6f354b"
    ;;
  x86_64)
    ASSET="bootrapz_x86_64_2026-11-20.zip"
    EXPECTED_SHA256="efa5a6a098548444e7bc33e5e78bafa4389c27e923a4b9546c7ed5f119890e3b"
    ;;
esac

URL="https://github.com/mirrorcashbd-coder/any-agent/releases/download/rootfs-v2/$ASSET"
DEST="$PROJECT_DIR/app/src/abi/$ARCH/assets/rootfs.zip"

sha256_of() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print $1}'
  else
    shasum -a 256 "$1" | awk '{print $1}'
  fi
}

mkdir -p "$(dirname "$DEST")"

if [ -f "$DEST" ]; then
  if [ "$(sha256_of "$DEST")" = "$EXPECTED_SHA256" ]; then
    echo "Preloaded rootfs already present and verified: $DEST"
    exit 0
  fi
  echo "Existing $DEST does not match the pinned SHA-256, replacing it."
fi

echo "Downloading $ASSET ($ARCH) from the rootfs-v2 release..."
curl -fSL --retry 3 -o "$DEST.part" "$URL"

GOT_SHA256="$(sha256_of "$DEST.part")"
if [ "$GOT_SHA256" != "$EXPECTED_SHA256" ]; then
  echo "SHA-256 mismatch for $ASSET:" >&2
  echo "  expected $EXPECTED_SHA256" >&2
  echo "  got      $GOT_SHA256" >&2
  rm -f "$DEST.part"
  exit 1
fi

mv "$DEST.part" "$DEST"
echo "Preloaded rootfs saved to $DEST (SHA-256 verified)."
