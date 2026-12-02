#!/usr/bin/env bash
# One-time import of the Telly app sources (MIT) into this repo as Telly/.
# Pinned upstream commit; applies the Xguide skeleton edits. Idempotent.
set -euo pipefail
TELLY_COMMIT="${TELLY_COMMIT:-bd7d70c422ebd391a3bde76f6203f1df5d45d268}"
tmp="$(mktemp -d)"
git clone --quiet https://github.com/johnpc/telly-apple "$tmp/telly"
git -C "$tmp/telly" checkout --quiet "$TELLY_COMMIT"
rm -rf Telly
cp -R "$tmp/telly/Telly" ./Telly
# iOS only: drop the tvOS layered icon set.
rm -rf "Telly/Assets.xcassets/TVAppIcon.brandassets"
# Own identifiers instead of upstream's.
sed -i 's/com\.johncorser\.telly\./com.ericthomason.xguide./' \
  Telly/Settings/SyncedConfigStore.swift \
  Telly/Settings/SecretStore.swift \
  Telly/Player/VLCKitPlayerEngine.swift
rm -rf "$tmp"
echo "Imported Telly@$TELLY_COMMIT: $(find Telly -type f | wc -l) files"
