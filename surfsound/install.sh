#!/usr/bin/env bash
set -euo pipefail

DMG_URL="https://imredcat.github.io/surfsound/downloads/SurfSound-macOS-arm64.dmg"
TMP_DIR="$(mktemp -d)"
DMG_PATH="${TMP_DIR}/SurfSound-macOS-arm64.dmg"
MOUNT_POINT="${TMP_DIR}/mnt"

cleanup() {
  if mount | grep -q "${MOUNT_POINT}"; then
    hdiutil detach "${MOUNT_POINT}" -quiet || true
  fi
  rm -rf "${TMP_DIR}"
}
trap cleanup EXIT

echo "Downloading SurfSound..."
curl -fsSL "${DMG_URL}" -o "${DMG_PATH}"

mkdir -p "${MOUNT_POINT}"
hdiutil attach "${DMG_PATH}" -mountpoint "${MOUNT_POINT}" -nobrowse -quiet

echo "Installing to /Applications/SurfSound.app..."
rm -rf /Applications/SurfSound.app
cp -R "${MOUNT_POINT}/SurfSound.app" /Applications/SurfSound.app
xattr -cr /Applications/SurfSound.app

echo "SurfSound installed successfully! Launching..."
open /Applications/SurfSound.app
