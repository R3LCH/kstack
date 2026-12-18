#!/usr/bin/env bash
set -euo pipefail
if (( $# > 1 )) || [[ ${1:-} != '' && $1 != --all ]]; then
  echo 'Usage: bash install.sh [--all]' >&2
  exit 2
fi
root=$(cd "$(dirname "$0")" && pwd -P)
base=${KSTACK_DEST:-$HOME/.omp}
agent=$base/agent
if [[ ${1:-} == --all ]]; then
  inventory=$(omp skill list --json)
fi
mkdir -p "$agent/skills" "$agent/extensions"
link() {
  if [[ -e $2 || -L $2 ]]; then
    printf 'Keeping %s\n' "$2"
  else
    ln -s "$1" "$2"
  fi
}
for skill in "$root"/skills/*; do
  link "$skill" "$agent/skills/${skill##*/}"
done
link "$root/kstack.ts" "$agent/extensions/kstack.ts"

if [[ ${1:-} == --all ]]; then
  deps=$base/kstack-deps
  mkdir -p "$deps"
  checkout() {
    local repo=$1 revision=$2 dest=$3
    if [[ ! -e $dest && ! -L $dest ]]; then
      git init -q "$dest"
      git -C "$dest" fetch --depth 1 "https://github.com/$repo.git" "$revision"
      git -C "$dest" switch --detach FETCH_HEAD
    fi
    if [[ $(git -C "$dest" rev-parse HEAD) != "$revision" ]]; then
      echo "Unexpected checkout at $dest; refusing to replace it." >&2
      exit 1
    fi
  }
  web=$deps/modern-web-guidance
  checkout GoogleChrome/modern-web-guidance f86bda736bdb4cf7391e097b74adb0c2c8b700d0 "$web"
  for name in chrome-extensions modern-web-guidance; do
    link "$web/skills/$name" "$agent/skills/$name"
  done
  if ! grep -q '"egm-review"' <<<"$inventory"; then
    checkout google/elephant-goldfish-model 72d06f52a2482885d9a64bd24b291c6e8628942c "$deps/egm"
    omp plugin link "$deps/egm"
  fi
fi
printf 'Restart OMP to load kstack.\n'
