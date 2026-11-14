# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# source the .env file
[[ -f ~/.config/shell/env ]] && source ~/.config/shell/env

HISTFILE=~/.histfile
HISTSIZE=1000000
SAVEHIST=1000000

# taken from stack
setopt hist_ignore_all_dups   # a repeated command replaces its older copy
setopt hist_ignore_space      # commands starting with a space aren't saved
setopt hist_find_no_dups
setopt hist_save_no_dups
setopt share_history          # all open terminals share one live history
setopt autocd extendedglob notify

unsetopt beep

bindkey -v # to set vim keybindings

# puts a huge fzf script into zsh
source <(fzf --zsh)
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
# to pick files fuzzily and paste them into the command line
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
bindkey -r '^T'                  # free Ctrl+T
bindkey '^F' fzf-file-widget     # file picker on Ctrl+F instead
# export FZF_CTRL_SHIFT_T_COMMAND="$FZF_DEFAULT_COMMAND"
# sets Ctrl-R to fuzzy search through history
# export FZF_ALT_C_COMMAND="$FZF_DEFAULT_COMMAND"

# source two plugins
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
#source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh   # must be the last line

# The following lines were added by compinstall
zstyle :compinstall filename "$HOME/.zshrc"

autoload -Uz compinit
compinit
# End of lines added by compinstall

# Add aliases
[[ -f ~/.config/shell/aliases ]] && source ~/.config/shell/aliases

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'      # case-insensitive: cd dow<TAB> → Downloads
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}       # colored file completion
# Only complete .tex files for the `nvim` command
zstyle ':completion:*:*:nvim:*' file-patterns '*.tex:tex-files' '%p:all-files'

source "$HOME/.local/share/powerlevel10k/powerlevel10k.zsh-theme"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.config/shell/p10k.zsh ]] || source ~/.config/shell/p10k.zsh

# zoxide
eval "$(zoxide init zsh)"

# Make zsh know about hosts already accessed by SSH
zstyle -e ':completion:*:(ssh|scp|sftp|rsh|rsync):hosts' hosts 'reply=(${=${${(f)"$(cat {/etc/ssh_,~/.ssh/known_}hosts(|2)(N) /dev/null)"}%%[# ]*}//,/ })'

# source the things specific to this machine like mamba
[[ -f ~/.config/shell/local ]] && source ~/.config/shell/local
