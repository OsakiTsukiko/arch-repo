#!/usr/bin/bash
# Build all packages in pkgbuilds/ and (re)generate the pacman repo in docs/x86_64
set -euo pipefail
cd "$(dirname "$0")"
REPO=osaki
OUT="$PWD/docs/x86_64"

for dir in pkgbuilds/*/; do
  (cd "$dir" && makepkg -sfc --noconfirm ${SIGN:+--sign} PKGDEST="$OUT")
done

cd "$OUT"
rm -f "$REPO".db* "$REPO".files*
repo-add ${SIGN:+--sign} "$REPO.db.tar.zst" ./*.pkg.tar.zst
# GitHub Pages does not serve symlinks: turn them into real files
for f in "$REPO".db "$REPO".files; do
  cp --remove-destination "$f.tar.zst" "$f"
  [ -e "$f.tar.zst.sig" ] && cp --remove-destination "$f.tar.zst.sig" "$f.sig" || true
done
echo "Done. Commit and push docs/ to publish."
