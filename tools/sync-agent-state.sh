#!/usr/bin/env bash
# sync-agent-state.sh — Claudio (rule HG8: repo-self-contained Claude state)
#
# Sweeps this project's Claude Code state from ~/.claude/projects/<slug>/ into
# <repo>/.agent-state/ so the repo is fully self-contained (committed while private).
#
# Modes:
#   (no args)   Manual / phase-boundary sweep: copy all transcripts + any legacy
#               memory dir; print a summary. Run before every closeout commit.
#   --hook      SessionEnd-hook mode: read the hook JSON from stdin, copy that
#               session's transcript first, then do the same sweep. ALWAYS exits 0
#               so it can never block a session from ending.
#   --dest DIR  Override the destination (testing only; default <repo>/.agent-state).
#
# Never deletes anything, never overwrites a newer file. POSIX-portable: uses only
# flags present in BOTH GNU coreutils and BSD/macOS userland (no -oP, -printf,
# xargs -r, cp -u, or readlink -f). Runs on macOS, Linux, WSL, and git-bash.

set -u
HOOK_MODE=0
DEST_OVERRIDE=""
while [ $# -gt 0 ]; do
    case "$1" in
        --hook) HOOK_MODE=1 ;;
        --dest) shift; DEST_OVERRIDE="${1:-}" ;;
        *) echo "sync-agent-state: unknown arg '$1'" >&2; [ "$HOOK_MODE" = 1 ] && exit 0 || exit 2 ;;
    esac
    shift
done

fail() { echo "sync-agent-state: $*" >&2; [ "$HOOK_MODE" = 1 ] && exit 0 || exit 1; }

# Copy src into dst_dir only if missing or strictly newer (portable `cp -u`).
# Returns 0 only when a copy actually happened, so callers can count it.
copy_if_newer() {
    _src="$1"; _dst="$2/$(basename "$1")"
    if [ ! -e "$_dst" ] || [ "$_src" -nt "$_dst" ]; then
        cp "$_src" "$_dst" 2>/dev/null && return 0
    fi
    return 1
}

# Canonicalize a directory path (portable `readlink -f`, dirs only).
canon() { ( cd "$1" 2>/dev/null && pwd -P ) || printf '%s' "$1"; }

# --- Locate repo root and destination ---
ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || ROOT="$(pwd)"
DEST="${DEST_OVERRIDE:-$ROOT/.agent-state}"
mkdir -p "$DEST/transcripts" || fail "cannot create $DEST"

CONFIG_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
copied=0

# --- Hook mode: grab this session's transcript path from the hook's stdin JSON ---
HOOK_SRC=""
if [ "$HOOK_MODE" = 1 ]; then
    input="$(cat 2>/dev/null || true)"
    # sed BRE instead of `grep -oP ... \K` (PCRE is GNU-only). A transcript path
    # never contains an escaped quote, so [^"]* is a safe field match.
    HOOK_SRC="$(printf '%s' "$input" | tr -d '\r\n' \
        | sed -n 's/.*"transcript_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' \
        | head -1 | sed -e 's/\\\\/\//g' -e 's/\\\//\//g')"
    [ -z "$HOOK_SRC" ] && [ -n "${CLAUDE_SESSION_TRANSCRIPT_PATH:-}" ] && HOOK_SRC="$CLAUDE_SESSION_TRANSCRIPT_PATH"
    if [ -n "$HOOK_SRC" ] && [ -f "$HOOK_SRC" ]; then
        copy_if_newer "$HOOK_SRC" "$DEST/transcripts" && copied=$((copied+1))
    fi
fi

# --- Find this project's dir under ~/.claude/projects ---
# Primary: Claude Code's slug transform (non-alphanumerics -> '-').
slug="$(printf '%s' "$ROOT" | sed 's/[^A-Za-z0-9]/-/g')"
PROJ_DIR="$CONFIG_DIR/projects/$slug"
# Fallback 1: the hook transcript's parent dir IS the project dir.
if [ ! -d "$PROJ_DIR" ] && [ -n "$HOOK_SRC" ]; then
    PROJ_DIR="$(dirname "$HOOK_SRC")"
fi
# Fallback 2: newest projects/* dir containing a transcript whose "cwd" is this repo.
if [ ! -d "$PROJ_DIR" ] && [ -d "$CONFIG_DIR/projects" ]; then
    _match="$(grep -rls "\"cwd\":\"$ROOT\"" "$CONFIG_DIR/projects" --include='*.jsonl' 2>/dev/null | head -1)"
    [ -n "$_match" ] && PROJ_DIR="$(dirname "$_match")"
fi
[ -d "${PROJ_DIR:-/nonexistent}" ] || { echo "sync-agent-state: no ~/.claude project dir found for $ROOT (nothing to sweep yet)"; exit 0; }

# --- Sweep 1: all transcripts (*.jsonl, recursive, PRESERVING relative paths — sub-agent
# transcripts in per-session subdirs can share basenames, so flattening would collide) ---
# `find -print0` is in both GNU and BSD find; `-printf '%P'` is GNU-only, so the
# leading './' is stripped in-shell instead.
while IFS= read -r -d '' rel; do
    rel="${rel#./}"
    d="$DEST/transcripts/$(dirname "$rel")"
    mkdir -p "$d" 2>/dev/null
    copy_if_newer "$PROJ_DIR/$rel" "$d" && copied=$((copied+1))
done < <(cd "$PROJ_DIR" && find . -name '*.jsonl' -type f -print0 2>/dev/null)

# --- Sweep 2: legacy memory dir (pre-autoMemoryDirectory) -> memory-imported/ for manual merge ---
if [ -d "$PROJ_DIR/memory" ] && [ "$(canon "$PROJ_DIR/memory")" != "$(canon "$DEST/memory")" ]; then
    mkdir -p "$DEST/memory-imported"
    imported=0
    while IFS= read -r -d '' mrel; do
        mrel="${mrel#./}"
        md="$DEST/memory-imported/$(dirname "$mrel")"
        mkdir -p "$md" 2>/dev/null
        copy_if_newer "$PROJ_DIR/memory/$mrel" "$md" && imported=$((imported+1))
    done < <(cd "$PROJ_DIR/memory" && find . -type f -print0 2>/dev/null)
    [ "$imported" -gt 0 ] \
        && echo "sync-agent-state: legacy ~/.claude memory copied to .agent-state/memory-imported/ (merge into .agent-state/memory/ manually)"
fi

total_local="$(find "$DEST/transcripts" -name '*.jsonl' -type f 2>/dev/null | wc -l | tr -d ' ')"
echo "sync-agent-state: swept $PROJ_DIR -> $DEST (files copied/updated this run: $copied; transcripts now held: $total_local)"
exit 0
