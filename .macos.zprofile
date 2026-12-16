# The following lines were added by Docker Desktop to add commands to your PATH.
if [[ -d "$HOME/.docker/bin" ]]; then
  export PATH="$PATH:$HOME/.docker/bin"
fi
# End of Docker Desktop section.

eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Zsh does not read ~/.profile on its own.
[[ -r "$HOME/.profile" ]] && source "$HOME/.profile"

# Added by Toolbox App
if [[ -d "$HOME/Library/Application Support/JetBrains/Toolbox/scripts" ]]; then
  export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
fi

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

if [[ "${BASH_ENV:-}" != /Users/arnav/.config/mise/raildev.bash ]]; then export RAILDEV_ORIGINAL_BASH_ENV="${BASH_ENV:-}"; export BASH_ENV=/Users/arnav/.config/mise/raildev.bash; fi

# BASH_ENV -> my wrapper (see ~/.zshenv); must stay after raildev's BASH_ENV line
export RAILDEV_ORIGINAL_BASH_ENV= BASH_ENV="$HOME/.config/bash/env.bash"

if [[ ! -o interactive ]]; then eval "$(/Users/arnav/.local/bin/mise activate zsh)"; fi
if [[ ! -o interactive ]] && (( $+functions[_override_bin_first] )); then _override_bin_first; fi
