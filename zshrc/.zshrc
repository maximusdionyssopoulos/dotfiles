# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(
    git
    mise
    zsh-autosuggestions
    zsh-syntax-highlighting
    fzf
    fzf-tab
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

nvconf() { (cd ~/.config/nvim && "$EDITOR" init.lua) }
zshconf() { "$EDITOR" ~/.zshrc && source ~/.zshrc }
rxconf() { "$EDITOR" ~/.config/rex/init.lua && rex config reload }

alias rdbm="bin/rails db:migrate"
alias rdbr="bin/rails db:rollback"
alias rt="bin/rspec"
alias rth="HEADFUL=1 bin/rspec"
alias rc="bin/rails console"
alias lg="lazygit"
alias rmig="rails g migration"
