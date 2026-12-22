#!/usr/bin/env bash
# Link the configs listed in links.txt into $HOME. For distros without
# home-manager; on NixOS and nix-darwin, home-manager does this from the same file.
# Anything already at a target that isn't the right link is moved to
# <target>.backup first. Safe to re-run.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

os="$(uname -s)"

while read -r src dest tags; do
	case "$src" in '' | '#'*) continue ;; esac
	case "$os $tags" in Darwin*linux-only*) continue ;; esac
	from="$repo/$src"
	to="$HOME/$dest"

	if [ ! -e "$from" ]; then
		echo "skip: $src is missing from the repo" >&2
		continue
	fi
	if [ "$(readlink "$to" 2>/dev/null)" = "$from" ]; then
		continue
	fi
	if [ -e "$to" ] || [ -L "$to" ]; then
		rm -rf "$to.backup"
		mv "$to" "$to.backup"
		echo "moved existing $to to $to.backup"
	fi
	mkdir -p "$(dirname "$to")"
	ln -s "$from" "$to"
	echo "linked $to -> $from"
done <"$repo/links.txt"
