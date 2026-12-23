#!/bin/sh
# Prepare a fresh cloud/dev environment for this starter:
#  - installs npm dependencies, including the pinned Bun package that
#    `flisk project` needs on PATH (flisk 1.4.x requires Bun 1.2+)
#  - points node_modules/.bin/bun at the @oven platform binary: bun's own
#    npm bin is a stub that only its postinstall script relinks, and this
#    install runs with --ignore-scripts
# Safe to re-run.
set -e
cd "$(dirname "$0")/.."

npm install --ignore-scripts

# npm can install a build this CPU cannot run (x64 without AVX2), so each one is started before it is linked.
found=
for candidate in node_modules/@oven/*/bin/bun; do
  if "$candidate" --version >/dev/null 2>&1; then
    mkdir -p node_modules/.bin
    ln -sf "../${candidate#node_modules/}" "node_modules/.bin/bun"
    found=1
    break
  fi
done

if [ -z "$found" ]; then
  echo "setup-dev-env: no Bun binary in node_modules/@oven runs on this machine" >&2
  exit 1
fi
