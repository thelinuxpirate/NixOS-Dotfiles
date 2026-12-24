#!/usr/bin/env bash
set -euo pipefail

DOTFILES="/etc/nixos/dotfiles"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"

declare -A sources=(
    [dunst]="$CONFIG/dunst/dunstrc"
    [git]="$CONFIG/git/config"
    [rofi]="$CONFIG/rofi/config.rasi"
    [tmux]="$CONFIG/tmux/tmux.conf"
    [starship]="${STARSHIP_CONFIG:-$CONFIG/starship.toml}"
    [zsh]="${ZDOTDIR:-$HOME}/.zshrc"
)

declare -A destinations=(
    [dunst]="dunst/dunstrc"
    [git]="git/config"
    [rofi]="rofi/config.rasi"
    [tmux]="tmux/tmux.conf"
    [starship]="starship.toml"
    [zsh]="zsh/.zshrc"
)

show_help() {
    echo "Usage: nixos-export <application|all>"
    echo "  all  Export every registered application"
    echo
    echo "Available applications:"
    printf '  %s\n' "${!sources[@]}" | sort
}

export_config() {
    local source="$1"
    local destination="$DOTFILES/$2"

    # Prevent running as root
    if (( EUID == 0 )); then
        echo "Run nixos-export without doas or sudo." >&2
        return 1
    fi

    # Check source
    if [[ ! -f "$source" ]]; then
        echo "Configuration not found: $source" >&2
        return 1
    fi

    # Protect existing symlinks
    if [[ -L "$destination" ]]; then
        echo "Refusing to overwrite symlink: $destination" >&2
        return 1
    fi

    if [[ -L "$(dirname "$destination")" ]]; then
        echo "Refusing to write through a symlinked directory: $destination" >&2
        return 1
    fi

    # Create destination directory
    mkdir -p "$(dirname "$destination")" || return 1

    # Export configuration
    if cmp -s "$source" "$destination"; then
        echo "[UNCHANGED] $2"
    else
        install -m 600 -T "$source" "$destination" || return 1
        echo "[EXPORTED] $2"
    fi

    # Privacy warning
    if [[ "$2" == git/config ]]; then
        echo "[WARNING] Review git/config for personal details before sharing." >&2
    fi

    # Portability warning
    if grep -qF '/nix/store/' "$destination"; then
        echo "[WARNING] $2 contains Nix store references" >&2
    fi
}

if (( $# > 1 )); then
    show_help >&2
    exit 2
fi

app="${1-help}"
case "$app" in
    help|-h|--help)
        show_help
        ;;
    all)
        status=0
        while IFS= read -r target; do
            if [[ -z "${destinations[$target]:-}" ]]; then
                echo "Missing export destination for $target" >&2
                status=1
                continue
            fi

            export_config "${sources[$target]}" "${destinations[$target]}" || status=1
        done < <(printf '%s\n' "${!sources[@]}" | sort)
        exit "$status"
        ;;
    *)
        if [[ ! "$app" =~ ^[a-zA-Z0-9_.-]+$ ]] || [[ -z "${sources[$app]:-}" ]]; then
            echo "Unknown application: $app" >&2
            echo "Run nixos-export --help" >&2
            exit 2
        fi

        if [[ -z "${destinations[$app]:-}" ]]; then
            echo "Missing export destination for $app" >&2
            exit 1
        fi

        export_config "${sources[$app]}" "${destinations[$app]}"
        ;;
esac
