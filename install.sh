#!/usr/bin/env bash
set -euo pipefail

REPO="${PLANNIE_REPO:-Andrew2142/plannie}"
BRANCH="${PLANNIE_BRANCH:-main}"
DEST_ROOT="${CODEX_HOME:-$HOME/.codex}/skills"
FORCE=0
DRY_RUN=0

print_help() {
  cat <<'EOF'
plannie installer

USAGE
  ./install.sh [flags]
  curl -fsSL https://raw.githubusercontent.com/Andrew2142/plannie/main/install.sh | bash

FLAGS
  --repo <owner/repo>   GitHub repo to download when not running from a local checkout.
  --branch <branch>     Git branch to download. Default: main.
  --dest <path>         Skills directory. Default: ${CODEX_HOME:-$HOME/.codex}/skills.
  --force               Replace an existing plannie install.
  --dry-run             Print actions without writing files.
  -h, --help            Show help.
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --repo)
      shift
      [ $# -gt 0 ] || { echo "error: --repo requires owner/repo" >&2; exit 2; }
      REPO="$1"
      ;;
    --branch)
      shift
      [ $# -gt 0 ] || { echo "error: --branch requires a value" >&2; exit 2; }
      BRANCH="$1"
      ;;
    --dest)
      shift
      [ $# -gt 0 ] || { echo "error: --dest requires a path" >&2; exit 2; }
      DEST_ROOT="$1"
      ;;
    --force)
      FORCE=1
      ;;
    --dry-run)
      DRY_RUN=1
      ;;
    -h|--help)
      print_help
      exit 0
      ;;
    *)
      echo "error: unknown flag: $1" >&2
      print_help >&2
      exit 2
      ;;
  esac
  shift
done

say() { printf '%s\n' "$1"; }
run() {
  if [ "$DRY_RUN" = 1 ]; then
    printf 'would run:'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || pwd)"
LOCAL_SKILL_DIR="$SCRIPT_DIR/plannie"
WORK_DIR=""

cleanup() {
  if [ -n "$WORK_DIR" ] && [ -d "$WORK_DIR" ]; then
    rm -rf "$WORK_DIR"
  fi
}
trap cleanup EXIT

if [ ! -f "$LOCAL_SKILL_DIR/SKILL.md" ]; then
  if [ -z "$REPO" ]; then
    cat >&2 <<'EOF'
error: could not find local plannie/SKILL.md and no repo was provided.

When installing through curl, pass the GitHub repo:

  curl -fsSL https://raw.githubusercontent.com/Andrew2142/plannie/main/install.sh | bash

Or set PLANNIE_REPO=owner/repo.
EOF
    exit 2
  fi

  command -v curl >/dev/null 2>&1 || { echo "error: curl is required" >&2; exit 2; }
  command -v tar >/dev/null 2>&1 || { echo "error: tar is required" >&2; exit 2; }

  WORK_DIR="$(mktemp -d)"
  say "Downloading $REPO@$BRANCH..."
  curl -fsSL "https://github.com/$REPO/archive/refs/heads/$BRANCH.tar.gz" |
    tar -xz -C "$WORK_DIR"
  skill_file="$(find "$WORK_DIR" -maxdepth 4 -type f -path "*/plannie/SKILL.md" -print -quit)"
  if [ -z "$skill_file" ]; then
    echo "error: plannie/SKILL.md was not found in $REPO@$BRANCH" >&2
    exit 1
  fi
  LOCAL_SKILL_DIR="$(dirname "$skill_file")"
fi

if [ ! -f "$LOCAL_SKILL_DIR/SKILL.md" ]; then
  echo "error: plannie/SKILL.md was not found" >&2
  exit 1
fi

DEST="$DEST_ROOT/plannie"

if [ -e "$DEST" ] && [ "$FORCE" != 1 ]; then
  cat >&2 <<EOF
error: $DEST already exists.

Re-run with --force to replace it.
EOF
  exit 1
fi

run mkdir -p "$DEST_ROOT"
if [ -e "$DEST" ]; then
  run rm -rf "$DEST"
fi
run cp -R "$LOCAL_SKILL_DIR" "$DEST"

say "Installed Plannie skill to $DEST"
say "Restart Codex, then try: \$plannie help me plan a feature"
