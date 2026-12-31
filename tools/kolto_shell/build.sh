#!/usr/bin/env bash
# Rebuilds site/vendor/kolto-shell/ from kolto-labs/site at a pinned commit.
# The output is committed, so you only run this to update the navbar.
#
#   tools/kolto_shell/build.sh            # build at the pinned commit
#   KOLTO_SITE_REF=<sha> tools/kolto_shell/build.sh
set -euo pipefail

SITE_REF="${KOLTO_SITE_REF:-ea50cc6492e0f806f404f14525d59ece2d1058e8}"
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
WORK="${KOLTO_SHELL_WORK:-$(mktemp -d)}"
OUT="$REPO/site/vendor/kolto-shell"

if [ -n "${KOLTO_SITE_DIR:-}" ]; then
  # Use an existing checkout (offline builds). It must be at $SITE_REF.
  have="$(git -C "$KOLTO_SITE_DIR" rev-parse HEAD)"
  [ "$have" = "$SITE_REF" ] || { echo "KOLTO_SITE_DIR is at $have, expected $SITE_REF" >&2; exit 1; }
  echo "== using $KOLTO_SITE_DIR @ $SITE_REF"
  rm -rf "$WORK/site" && mkdir -p "$WORK" && cp -r "$KOLTO_SITE_DIR" "$WORK/site"
else
  echo "== fetching kolto-labs/site @ $SITE_REF into $WORK"
  rm -rf "$WORK/site" && mkdir -p "$WORK/site"
  git init -q "$WORK/site"
  git -C "$WORK/site" remote add origin https://github.com/kolto-labs/site.git
  git -C "$WORK/site" fetch -q --depth 1 origin "$SITE_REF"
  git -C "$WORK/site" checkout -q FETCH_HEAD
fi

APP="$WORK/site/site-live"
cp "$HERE/shell.tsx" "$HERE/router-shim.tsx" "$APP/src/"
cp "$HERE/vite.shell.config.ts" "$APP/"

# Only what the navbar needs, not the site's full dev toolchain.
cat > "$APP/package.json" <<'JSON'
{
  "name": "kolto-shell-build", "private": true, "type": "module",
  "dependencies": { "react": "^19.3.0", "react-dom": "^19.3.0", "marked": "^18.0.14" },
  "devDependencies": { "vite": "^7.3.6", "@vitejs/plugin-react": "^5.2.0", "postcss": "^8.5.0" }
}
JSON
(cd "$APP" && npm install --include=dev --no-audit --no-fund --ignore-scripts --loglevel=error)

echo "== building"
(cd "$APP" && NODE_ENV=production npx vite build -c vite.shell.config.ts --logLevel warn)

echo "== trimming CSS to the navbar and dialogs"
cp "$HERE/filter-css.mjs" "$APP/"
(cd "$APP" && node filter-css.mjs dist-shell/shell.css dist-shell/shell.min.css)

rm -rf "$OUT"
mkdir -p "$OUT"
cp -r "$APP/dist-shell/shell.js" "$APP/dist-shell/chunks" "$OUT/"
[ -d "$APP/dist-shell/assets" ] && cp -r "$APP/dist-shell/assets" "$OUT/" || true
cp "$APP/dist-shell/shell.min.css" "$OUT/shell.css"
printf '%s\n' "$SITE_REF" > "$OUT/SOURCE_COMMIT"
du -sh "$OUT"; find "$OUT" -type f | wc -l
