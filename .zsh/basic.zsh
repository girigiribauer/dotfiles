# ---------------------------------------------------------------------------- #
# $HOME/.zsh/basic.zsh
# ---------------------------------------------------------------------------- #

# Go
export GOROOT="/usr/local/go"
export PATH="$PATH:/usr/local/go"

# Python
export PATH="/usr/local/opt/python/libexec/bin:$PATH"
export CLOUDSDK_PYTHON=/usr/local/bin/python3

# gcc
alias gcc=/usr/local/Cellar/gcc/14.1.0/bin/gcc-14

# disable inline expansion in wildcard
#set -o noglob

# alias make="nocorrect make"

# oh-my-zsh globalias
export GLOBALIAS_FILTER_VALUES="*"

# oh-my-zsh vi-mode
export VI_MODE_RESET_PROMPT_ON_MODE_CHANGE=true
export MODE_INDICATOR="%F{yellow}[NORMAL]%f"
export INSERT_MODE_INDICATOR="%F{red}[INSERT]%f"
setopt TRANSIENT_RPROMPT

# volta (Node Version Control)
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"

# The next line updates PATH for the Google Cloud SDK.
if [ -f "$HOME/bin/google-cloud-sdk/path.zsh.inc" ]; then . "$HOME/bin/google-cloud-sdk/path.zsh.inc"; fi

# The next line enables shell command completion for gcloud.
if [ -f "$HOME/bin/google-cloud-sdk/completion.zsh.inc" ]; then . "$HOME/bin/google-cloud-sdk/completion.zsh.inc"; fi

# Git
export GIT_CLONE_PROTECTION_ACTIVE=false

# Docker
export PATH=$PATH:~/.docker/bin
export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

export PATH="$HOME/bin:$PATH"

eval "$(fnm env --use-on-cd --shell zsh)"

