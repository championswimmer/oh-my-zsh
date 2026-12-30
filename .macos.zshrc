# Use Homebrew zsh for interactive sessions (account shell changes require a password).
if [[ -x /opt/homebrew/bin/zsh && -o interactive && -z $ZSH_EXECUTION_STRING && "$ZSH_VERSION" != "$(/opt/homebrew/bin/zsh -fc 'print -r -- $ZSH_VERSION')" ]]; then
  if [[ -o login ]]; then exec /opt/homebrew/bin/zsh -l; else exec /opt/homebrew/bin/zsh; fi
fi

export GOPATH=$HOME/go
command -v go >/dev/null 2>&1 && export PATH=$PATH:$(go env GOPATH)/bin
# Prefer OrbStack's Docker completions when installed; keep Docker Desktop as a fallback.
if [[ -d "$HOME/.orbstack/shell/completions/zsh" ]]; then
  fpath=("$HOME/.orbstack/shell/completions/zsh" ${fpath:#"$HOME/.orbstack/shell/completions/zsh"})
elif [[ -d "$HOME/.docker/completions" ]]; then
  fpath=("$HOME/.docker/completions" ${fpath:#"$HOME/.docker/completions"})
fi


# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

# autoload -U compinit && compinit


# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-zsh is loaded.
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
#ZSH_THEME="spaceship"
# ZSH_THEME="powerlevel10k/powerlevel10k"


# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

export NVM_AUTO_USE=true
export NVM_LAZY_LOAD=true

ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
ZSH_AUTOSUGGEST_STRATEGY=(
	match_prev_cmd
	completion
)

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
	dotenv
	direnv
#	git
	gh
	zsh-completions
	brew
	docker
	zsh-nvm
#	npm
	zsh-npm-scripts-autocomplete
#	rbenv
	bun
	zsh-llm-assist
	zsh-tree-muxer
	zsh-autosuggestions
)

# zsh-autocomplete must be sourced BEFORE oh-my-zsh (it runs its own compinit).
source $HOME/.oh-my-zsh/custom/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh

source $ZSH/oh-my-zsh.sh

# Fix: zsh-autocomplete creates history-search-backward (the Alt+Up widget) inside a
# precmd hook that runs after zsh-autosuggestions' one-time widget binding pass, and
# zsh-autocomplete puts it on autosuggestions' ignore list, so it never gets wrapped and
# a pending ghost suggestion is left stranded (as real-looking text) after the Alt+Up
# menu's ';' suffix while cycling matches. Un-ignore it and re-bind after it's created.
_fix_autosuggest_history_menu() {
  ZSH_AUTOSUGGEST_IGNORE_WIDGETS=(${ZSH_AUTOSUGGEST_IGNORE_WIDGETS:#history-search-backward})
  _zsh_autosuggest_bind_widgets
}
add-zsh-hook precmd _fix_autosuggest_history_menu

# Keep Option+Up available even if autocomplete initialized in a different keymap.
# Some terminals encode it as a double Escape; others use an Alt modifier.
_bind_option_up_history_menu() {
  local keymap key
  for keymap in emacs viins; do
    for key in $'\e[1;3A' $'\e\e[A' $'\e\eOA' $'\e[1;9A'; do
      bindkey -M "$keymap" "$key" history-search-backward
    done
  done
}
add-zsh-hook precmd _bind_option_up_history_menu

# Autocomplete
bindkey              '^I' menu-select
bindkey "$terminfo[kcbt]" menu-select

# Shift+Right takes next word of suggestion
bindkey "$terminfo[kRIT]" forward-word


# zsh-tree-muxer: open worktrees as a tab in the current Rex session, not a new session
export ZTM_REX_MODE=window

# ZSH LLM Assist Configuration
export ZSH_LLM_CLI_TOOL="antigravity" # copilot, gemini, claude, codex, antigravity, grok-build, opencode, pi
export ZSH_LLM_CLAUDE_MODEL="claude-haiku-5-5"
export ZSH_LLM_CODEX_MODEL="gpt-6-luna"
export ZSH_LLM_ANTIGRAVITY_MODEL="gemini-4-hydrogen-low"
# export ZSH_LLM_CLI_DEBUG=true
bindkey '^_' llm_explain # bind Option+? to explain
bindkey '^@' llm_suggest # bind Option+Space to suggest



# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/rsa_id"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

alias pg_start='brew services start postgresql'
alias pg_stop='brew services stop postgresql'
alias pg_restart='brew services restart postgresql'

alias nicedate='date "+ %Y-%m-%d_%H:%M:%p"'
alias ls='ls --color -p'

command -v rbenv >/dev/null 2>&1 && eval "$(rbenv init -)"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"


# Load Powerlevel10k configuration.
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"

# bun completions
[ -s "$HOME/.oh-my-zsh/completions/_bun" ] && source "$HOME/.oh-my-zsh/completions/_bun"

# Added by Windsurf
export PATH="$HOME/.codeium/windsurf/bin:$PATH"

# opencode
export PATH=$HOME/.opencode/bin:$PATH

# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.cache/lm-studio/bin"
# End of LM Studio CLI section

# Use oh-my-posh instead of powerlevel10k
setopt TRANSIENT_RPROMPT
eval "$(oh-my-posh init zsh --config "$HOME/.oh-my-zsh/p10k.omp.json")"

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# GCloud CLI 
export PATH=/opt/homebrew/share/google-cloud-sdk/bin:"$PATH"

# GitHub MCP server auth (reuses the GitHub CLI keyring token when available).
# Don't emit an error on SSH sessions where the CLI has no OAuth token.
if github_token="$(command gh auth token 2>/dev/null)" && [[ -n $github_token ]]; then
  export GITHUB_PERSONAL_ACCESS_TOKEN="$github_token"
else
  unset GITHUB_PERSONAL_ACCESS_TOKEN
fi
unset github_token


# 1Password SSH agent for ssh-add, git and other tools (ssh itself uses IdentityAgent in ~/.ssh/config)
[[ -S "$HOME/.1password/agent.sock" ]] && export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"

true
alias tailscale="/Applications/Tailscale.app/Contents/MacOS/Tailscale"


eval "$(/Users/arnav/.local/bin/mise activate zsh)"
# override-bin back on top after mise's hooks on every prompt and cd (see ~/.zshenv)
if (( $+functions[_override_bin_first] )); then
  precmd_functions+=(_override_bin_first)
  chpwd_functions+=(_override_bin_first)
fi

if [[ "${BASH_ENV:-}" != /Users/arnav/.config/mise/raildev.bash ]]; then export RAILDEV_ORIGINAL_BASH_ENV="${BASH_ENV:-}"; export BASH_ENV=/Users/arnav/.config/mise/raildev.bash; fi
eval "$(/usr/bin/env PATH_HELPER_ROOT="$HOME/.raildev" /usr/libexec/path_helper -s)"

# raildev shell completion
[[ -r "$HOME/.raildev/completions/_raildev" ]] && { fpath=("$HOME/.raildev/completions" $fpath); autoload -Uz compinit; (( $+functions[compdef] )) || compinit -i; autoload -Uz _raildev; compdef _raildev raildev; }

# BASH_ENV -> my wrapper (see ~/.zshenv); must stay after raildev's BASH_ENV line
export RAILDEV_ORIGINAL_BASH_ENV= BASH_ENV="$HOME/.config/bash/env.bash"

# clove: cd into clones, completions
eval "$(clove shell-init zsh)"

(( $+functions[_override_bin_first] )) && _override_bin_first
