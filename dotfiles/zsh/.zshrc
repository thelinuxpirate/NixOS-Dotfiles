typeset -U path cdpath fpath manpath
for profile in ${(z)NIX_PROFILES}; do
  fpath+=($profile/share/zsh/site-functions $profile/share/zsh/$ZSH_VERSION/functions $profile/share/zsh/vendor-completions)
done

HELPDIR="/nix/store/3rsn6cchwksggj0l65x0as2irx8r3n00-zsh-5.9.2/share/zsh/$ZSH_VERSION/help"

autoload -U compinit && compinit
source /nix/store/s2933a4vkyl43i5q9fx15z8hpchhnmd0-zsh-autosuggestions-0.7.1/share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(history)


# History options should be set in .zshrc and after oh-my-zsh sourcing.
# See https://github.com/nix-community/home-manager/issues/177.
HISTSIZE="10000"
SAVEHIST="10000"

HISTFILE="/home/trong/.zsh_history"
[[ -d ${HISTFILE:h} ]] || mkdir -p "${HISTFILE:h}"

# Set shell options
set_opts=(
  HIST_FCNTL_LOCK HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
  NO_APPEND_HISTORY NO_EXTENDED_HISTORY NO_HIST_EXPIRE_DUPS_FIRST
  NO_HIST_FIND_NO_DUPS NO_HIST_IGNORE_ALL_DUPS NO_HIST_SAVE_NO_DUPS
)
for opt in "${set_opts[@]}"; do
  setopt "$opt"
done
unset opt set_opts

if [[ "$TERM" != "dumb" && "$TERM" != "linux" ]]; then
  eval "$(/nix/store/jk4rb5zwm83i9kjj7cwj4m5vikpmsw73-starship-1.28.0/bin/starship init zsh)"
fi

alias -- ..='cd ..'
alias -- ...='cd ../..'
alias -- bcat=bat
alias -- build-nixos='doas nixos-rebuild build --flake /etc/nixos#TheCaribbean'
alias -- c=clear
alias -- check-nixos='doas nix flake check --no-build /etc/nixos'
alias -- clean-nix='doas nix-collect-garbage --delete-older-than 7d'
alias -- d=doas
alias -- ga='git add'
alias -- gc='git commit'
alias -- generations='doas nixos-rebuild list-generations'
alias -- gl='git log --oneline --graph --decorate'
alias -- gp='git push'
alias -- gs='git status'
alias -- ll='eza -lah --icons'
alias -- ls='eza --icons'
alias -- lsblk='lsblk -f'
alias -- lt='eza --tree --icons'
alias -- nixos='cd /etc/nixos'
alias -- optimise-nix='doas nix-store --optimise'
alias -- rebuild='doas nixos-rebuild switch --flake /etc/nixos#TheCaribbean'
alias -- s=sudo
alias -- t='tree -A -C'
source /nix/store/fzm7821vw2vs1w1lg56m97nmm1b23r04-zsh-syntax-highlighting-0.8.0/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main)


