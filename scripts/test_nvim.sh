#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Neovim exits 0 even when startup errors, but headless it prints them, so any output is a failure
if ! output="$(nvim --headless "$root/nvim/init.lua" '+sleep 2' +qa 2>&1)" || [ -n "$output" ]; then
	echo "$output" >&2
	echo "nvim startup failed" >&2
	exit 1
fi

echo "nvim startup ok"
