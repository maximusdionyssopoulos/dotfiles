# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(
    git
    mise
    zsh-autosuggestions
    zsh-syntax-highlighting
    fzf
)

source $ZSH/oh-my-zsh.sh

# User configuration
# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

alias finder="open $1 -a \"Finder\""

alias rdbm="bin/rails db:migrate"
alias rdbr="bin/rails db:rollback"
alias rt="bin/rspec"
alias rc="bin/rails console"
alias lg="lazygit"
alias rmig="rails g migration"
# rmig() {
#   rails g migration "$1" || return
#   "$EDITOR" "$(ls -t db/migrate/* | head -n 1)"
# }

set_theme() {
  local MODE=""

  if [[ "$1" == "--dark" ]]; then
    MODE="dark"
  elif [[ "$1" == "--light" ]]; then
    MODE="light"
  else
    echo "Usage: set-theme --dark | --light"
    return 1
  fi

  local THEME_STATE="$HOME/.config/theme/state"
  printf "%s" "$MODE" > "$THEME_STATE"

  local GHOSTTY_CONFIG="$HOME/Library/Application Support/com.mitchellh.ghostty/config"
  if [[ -f "$GHOSTTY_CONFIG" ]]; then
    sed -i '' "s/^theme = .*/theme = melange-$MODE/" "$GHOSTTY_CONFIG"
    killall -SIGUSR2 ghostty 2>/dev/null
  else
    echo "✖ Ghostty config not found at $GHOSTTY_CONFIG"
  fi

  killall -USR1 nvim 2>/dev/null
}

