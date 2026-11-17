typeset -U path

# PATH expansion
[[ -d "$HOME/.local/bin" ]] && path=("$HOME/.local/bin" $path)

[[ -f "$HOME/.local/bin/env" ]] && . "$HOME/.local/bin/env"

[[ -d "$HOME/.aspire/bin" ]] && path=("$HOME/.aspire/bin" $path)
[[ -d "$HOME/.dotnet/tools" ]] && path=($path "$HOME/.dotnet/tools")

[[ -d "$HOME/.mix/escripts" ]] && path=($path "$HOME/.mix/escripts")

export PATH
