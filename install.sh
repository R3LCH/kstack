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
  export PI_CODING_AGENT_DIR="$agent"
  command -v jq >/dev/null || { echo 'Install jq for --all' >&2; exit 1; }
  command -v omp >/dev/null || { echo 'Install OMP for --all' >&2; exit 1; }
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
  dest="$agent/skills/${skill##*/}"
  link "$skill" "$dest"
  [[ -f $dest/SKILL.md && -r $dest/SKILL.md && -s $dest/SKILL.md ]] ||
    { echo "Unreadable skill at $dest; repair the existing installation." >&2; exit 1; }
done
link "$root/kstack.ts" "$agent/extensions/kstack.ts"
[[ $(realpath -e "$agent/extensions/kstack.ts") == "$root/kstack.ts" ]] ||
  { echo "Conflicting $agent/extensions/kstack.ts; move it before installing." >&2; exit 1; }

if [[ ${1:-} == --all ]]; then
  deps=$base/kstack-deps
  mkdir -p "$deps"
  checkout() {
    local repo=$1 revision=$2 dest=$3
    if [[ ! -e $dest && ! -L $dest ]]; then
      (
        stage=$(mktemp -d "$deps/.fetch.XXXXXXXX")
        trap 'rm -rf "$stage"' EXIT
        git init -q "$stage"
        git -C "$stage" fetch --depth 1 "https://github.com/$repo.git" "$revision"
        git -C "$stage" switch --detach FETCH_HEAD
        [[ $(git -C "$stage" rev-parse HEAD) == "$revision" ]]
        mv -Tn "$stage" "$dest"
      )
    fi
    if [[ $(git -C "$dest" rev-parse HEAD) != "$revision" ]]; then
      echo "Unexpected checkout at $dest; refusing to replace it." >&2
      exit 1
    fi
  }
  web=$deps/modern-web-guidance
  checkout GoogleChrome/modern-web-guidance f86bda736bdb4cf7391e097b74adb0c2c8b700d0 "$web"
  git -C "$web" diff --quiet HEAD -- skills ||
    { echo "Missing or modified web skill resources in $web" >&2; exit 1; }
  for name in chrome-extensions modern-web-guidance; do
    link "$web/skills/$name" "$agent/skills/$name"
  done
  inventory=$(omp skill list --json)
  for name in chrome-extensions modern-web-guidance; do
    path=$(jq -er --arg name "$name" '.skills[] | select(.name == $name) | .filePath' <<<"$inventory") || path=
    [[ -f $path && $path -ef "$web/skills/$name/SKILL.md" ]] ||
      { echo "OMP must resolve $name from $web; check existing links." >&2; exit 1; }
  done
  for skill in "$root"/skills/*; do
    path=$(jq -er --arg name "${skill##*/}" '.skills[] | select(.name == $name) | .filePath' <<<"$inventory") || path=
    [[ -f $path && ${path%/*} -ef $skill ]] ||
      { echo "OMP must resolve ${skill##*/} from $skill; check existing links." >&2; exit 1; }
  done
fi
printf 'Restart OMP to load kstack.\n'
