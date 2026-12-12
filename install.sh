#!/bin/sh
# Install or uninstall the skill and its rules through symlinks.
#
# With --global the destinations are ~/.claude/skills and ~/.claude/rules;
# otherwise the current directory, assumed to be a Claude-powered project,
# gets .claude/skills and .claude/rules. With --uninstall the same
# destinations are computed and the links removed.
#
# On install, an existing correct symlink is left alone; anything else
# already at a destination is refused, never overwritten. On uninstall, only
# a symlink pointing at this repo is removed; anything else is refused.

set -eu

repo_dir="$(cd "$(dirname "$0")" && pwd)"
action="install"
global=false

for arg in "$@"; do
    case "$arg" in
        --global) global=true ;;
        --uninstall) action="uninstall" ;;
        *) echo "unknown option: $arg (expected --global, --uninstall)" >&2; exit 1 ;;
    esac
done

if $global; then
    skills_dir="${SKILLS_DIR:-$HOME/.claude/skills}"
    rules_dir="${RULES_DIR:-$HOME/.claude/rules}"
else
    skills_dir="${SKILLS_DIR:-.claude/skills}"
    rules_dir="${RULES_DIR:-.claude/rules}"
fi

link() {
    src="$1"
    dst="$2"
    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
        echo "ok      $dst"
        return
    fi
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        echo "refusing to overwrite $dst — remove it first if intended" >&2
        exit 1
    fi
    ln -s "$src" "$dst"
    echo "linked  $dst -> $src"
}

unlink() {
    src="$1"
    dst="$2"
    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
        rm "$dst"
        echo "removed $dst"
    elif [ -e "$dst" ] || [ -L "$dst" ]; then
        echo "refusing to remove $dst — not a symlink to $src" >&2
        exit 1
    else
        echo "absent  $dst"
    fi
}

if [ "$action" = install ]; then
    mkdir -p "$skills_dir" "$rules_dir"
    apply=link
else
    apply=unlink
fi

$apply "$repo_dir" "$skills_dir/feature-branching"
for rule in "$repo_dir"/rules/*.md; do
    $apply "$rule" "$rules_dir/$(basename "$rule")"
done
