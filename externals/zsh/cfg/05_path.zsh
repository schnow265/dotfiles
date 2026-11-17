typeset -U path

# PATH expansion
[[ -d "$HOME/.asdf/shims" ]] && path=("$HOME/.asdf/shims" $path) # give asdf first path privilegde

[[ -d "$HOME/.local/bin" ]] && path=("$HOME/.local/bin" $path)

[[ -f "$HOME/.local/bin/env" ]] && . "$HOME/.local/bin/env"

[[ -d "$HOME/.aspire/bin" ]] && path=("$HOME/.aspire/bin" $path)
[[ -d "$HOME/.dotnet/tools" ]] && path=($path "$HOME/.dotnet/tools")
[[ -d "$HOME/.lmstudio/bin" ]] && path=("$HOME/.lmstudio/bin" $path)

[[ -d "$HOME/.local/share/external/emacs-cfg/doom/bin" ]] && path=("$HOME/.local/share/external/emacs-cfg/doom/bin" $path)
[[ -d "$HOME/.mix/escripts" ]] && path=($path "$HOME/.mix/escripts")

export PATH
