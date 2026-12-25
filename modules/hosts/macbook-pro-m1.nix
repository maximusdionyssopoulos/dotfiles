{
  config,
  inputs,
  self,
  ...
}:
let
  inherit (config.flake) modules;
in
{
  flake.darwinConfigurations.macbook-pro-m1 = inputs.nix-darwin.lib.darwinSystem {
    modules = [ modules.darwin.macbook-pro-m1 ];
  };

  flake.modules.darwin.macbook-pro-m1 = { pkgs, ... }: {
    imports = [
      inputs.hjem.darwinModules.default
      inputs.nix-homebrew.darwinModules.nix-homebrew
      modules.darwin.zsh
      modules.darwin.rex
    ];

    system.primaryUser = "max";
    users.users.max.home = "/Users/max";
    users.users.max.name = "max";

    nix-homebrew = {
      enable = true;
      user = "max";
      autoMigrate = true;
    };
    homebrew.enable = true;
    homebrew.onActivation.cleanup = "uninstall";

    hjem.users.max.imports = [
      modules.hjem.zsh
      modules.hjem.rex
    ];
    hjem.users.max.packages = [
      (self.wrappers.neovim.wrap { inherit pkgs; })
    ];

    nix.enable = false;
    nixpkgs.hostPlatform = "aarch64-darwin";
    system.stateVersion = 6;
  };
}
