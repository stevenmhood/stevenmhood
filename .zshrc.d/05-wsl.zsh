# https://github.com/microsoft/WSL/issues/5065
function wsl_interop() {
    export WSL_INTEROP=/run/WSL/$(ls -tr /run/WSL | head -n1)
}
[[ -d /run/WSL ]] && wsl_interop

# Manage the bare dotfiles repo (home only)
[[ -d /run/WSL ]] && alias dot='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
