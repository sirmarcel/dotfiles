
# >>> dotfiles: start fish >>>
# Hand interactive bash shells over to fish. Bypass with: NO_FISH=1 bash
if [[ $- == *i* ]] && [[ -z "${NO_FISH:-}" ]] && [[ -x "$HOME/.local/bin/fish" ]] \
  && [[ "$(ps -o comm= -p "$PPID" 2>/dev/null)" != *fish* ]]; then
  exec "$HOME/.local/bin/fish"
fi
# <<< dotfiles: start fish <<<
