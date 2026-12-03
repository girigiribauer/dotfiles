# ---------------------------------------------------------------------------- #
# $HOME/.zsh/tmux.zsh
# ---------------------------------------------------------------------------- #

if [[ -o interactive ]] && [[ -z "$TMUX" ]] && [[ "$TERM_PROGRAM" == "ghostty" ]]
then
  tmux has-session -t works 2>/dev/null || tmux new -s works
  tmux attach -t works
fi
