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
  revision=72d06f52a2482885d9a64bd24b291c6e8628942c
  if ! jq -e 'any(.skills[]; .name | startswith("egm-"))' <<<"$inventory" >/dev/null; then
    checkout google/elephant-goldfish-model "$revision" "$deps/egm"
    omp plugin marketplace add "$deps/egm"
    omp plugin install egm@egm
  fi
  inventory=$(omp skill list --json)
  incompatible() {
    echo "Missing or incompatible EGM plugin ($revision); existing installation preserved." >&2
    exit 1
  }
  plugin=
  for name in egm-{bootstrap,brainstorm,draft,drift-report,resolve,review,review-loop}; do
    path=$(jq -er --arg name "$name" '.skills[] | select(.name == $name) | .filePath' <<<"$inventory") || incompatible
    physical=$(realpath "$path") || incompatible
    rootdir=${physical%/skills/*}
    [[ -f $physical && $physical == "$rootdir/skills/$name/SKILL.md" ]] || incompatible
    [[ -z $plugin || $plugin == "$rootdir" ]] || incompatible
    plugin=$rootdir
  done
  [[ $(git -C "$plugin" rev-parse HEAD) == "$revision" ]] || incompatible
  git -C "$plugin" diff --quiet HEAD -- .plugin .claude-plugin agents resources docs skills scripts || incompatible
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
