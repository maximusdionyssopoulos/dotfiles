{ ... }: {
  flake.modules.darwin.zsh = {
    programs.zsh.enable = true;
    programs.zsh.shellInit = ''
      export ZDOTDIR="$HOME/.config/zsh"
    '';
  };

  flake.modules.hjem.zsh = { pkgs, ... }: {
    packages = [
      pkgs.oh-my-zsh
      pkgs.fzf
      pkgs.zsh-vi-mode
      pkgs.zsh-fzf-tab
      pkgs.zsh-autosuggestions
      pkgs.zsh-syntax-highlighting
    ];

    xdg.config.files."zsh/.zshrc".text = ''
      export ZSH="${pkgs.oh-my-zsh}/share/oh-my-zsh"
      ZSH_THEME="flazz"

      plugins=(git)

      zstyle ':omz:update' mode disabled
      source $ZSH/oh-my-zsh.sh

      if [[ -n $SSH_CONNECTION ]]; then
        export EDITOR='vim'
      else
        export EDITOR='nvim'
      fi

      ZVM_INIT_MODE=sourcing
      source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
      source <(fzf --zsh)
      source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
      source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
      source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    '';
  };
}
