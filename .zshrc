eval "$(/opt/homebrew/bin/brew shellenv zsh)"
eval "$(mise activate zsh)"

if [[ -z "$TMUX" && "$TERM_PROGRAM" == "ghostty" ]]; then
  tmux new-session -A -s works
fi

[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

autoload -Uz compinit
compinit

HISTSIZE=100000
SAVEHIST=100000
setopt share_history hist_ignore_all_dups hist_ignore_space

autoload -Uz vcs_info
setopt prompt_subst
zstyle ':vcs_info:git:*' formats ' (%b)'
zstyle ':vcs_info:git:*' actionformats ' (%b|%a)'
precmd() { vcs_info }
PROMPT='%F{cyan}%~%f%F{yellow}${vcs_info_msg_0_}%f %# '

export EDITOR=vim
bindkey -v
KEYTIMEOUT=1
bindkey '^?' backward-delete-char
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line
bindkey '^R' history-incremental-search-backward

zle-keymap-select() {
  if [[ $KEYMAP == vicmd ]]; then
    printf '\e[2 q'
  else
    printf '\e[6 q'
  fi
}
zle-line-init() { printf '\e[6 q' }
zle-line-finish() { printf '\e[2 q' }
zle -N zle-keymap-select
zle -N zle-line-init
zle -N zle-line-finish

expand-git-alias() {
  [[ ${LBUFFER##* } == g* ]] && zle _expand_alias
  zle self-insert
}
zle -N expand-git-alias
bindkey ' ' expand-git-alias
bindkey -M isearch ' ' self-insert

alias ls="ls -G"
alias ll="ls -lh"
alias la="ls -lAh"

alias xcode="open -a /Applications/Xcode.app"

alias gst="git status"
alias ga="git add"
alias gc="git commit --verbose"
alias gca="git commit --verbose --all"
alias gd="git diff"
alias gds="git diff --staged"
alias gb="git branch"
alias gco="git checkout"
alias gsw="git switch"
alias gf="git fetch"
alias gl="git pull"
alias gp="git push"
alias glog="git log --oneline --decorate --graph"
