
[[ -f "$HOME/.rokit/env" ]] && . "$HOME/.rokit/env"

# Default fnm Node for non-interactive shells (scripts, agents). Interactive
# shells prepend their own per-shell path in .zshrc.d/40-node.zsh.
[[ -d "$HOME/.local/share/fnm/aliases/default/bin" ]] && path=("$HOME/.local/share/fnm/aliases/default/bin" $path)
