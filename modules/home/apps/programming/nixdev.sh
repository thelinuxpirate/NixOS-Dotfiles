#!/usr/bin/env bash
# helper script for nix-direnv

set -euo pipefail

sourceFlake="${NIXDEV_FLAKE:-/etc/nixos}"
template="${1:-help}"

if (( $# > 1 )); then
    echo "Usage: nixdev <list|template>" >&2
    exit 2
fi

case "$template" in
    help|-h|--help)
        echo "Usage: nixdev <list|template>"
        echo
        echo "Examples:"
        echo "  nixdev list"
        echo "  nixdev cpp"
        echo "  nixdev python"
        exit 0
        ;;

    list)
        nix eval --json "$sourceFlake#templates" \
            --apply builtins.attrNames |
            jq -r '.[]'
        exit 0
        ;;
esac

# protect existing development environments
for file in flake.nix flake.lock .envrc; do
    if [[ -e "$file" || -L "$file" ]]; then
        echo "[ERROR] Already exists: $file" >&2
        exit 1
    fi
done

# initialize template in a temporary directory
target="$PWD"
stage=$(mktemp -d)

trap 'rm -rf -- "$stage"' EXIT

(
    cd "$stage"
    nix flake init -t "$sourceFlake#$template"
)

# preserve the existing Git configuration
if [[ -e .gitignore || -L .gitignore ]]; then
    rm -f "$stage/.gitignore"
    echo "[INFO] Existing .gitignore preserved"
    echo "[INFO] Remember to ignore .direnv/"
fi

# copy template without overwriting existing files
cp -Rn "$stage/." "$target/"

echo "[CREATED] $template development environment"
echo "[LOCATION] $target"
echo
echo "Review .envrc and flake.nix, then run:"
echo "  direnv allow"
