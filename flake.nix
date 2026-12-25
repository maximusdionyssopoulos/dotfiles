{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  inputs.nix-darwin.url = "github:nix-darwin/nix-darwin";
  inputs.nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

  inputs.flake-parts.url = "github:hercules-ci/flake-parts";
  inputs.flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";

  inputs.import-tree.url = "github:denful/import-tree";

  inputs.hjem.url = "github:feel-co/hjem";
  inputs.hjem.inputs.nixpkgs.follows = "nixpkgs";

  inputs.nix-wrapper-modules.url = "github:nix-community/nix-wrapper-modules";
  inputs.nix-wrapper-modules.inputs.nixpkgs.follows = "nixpkgs";

  inputs.nix-homebrew.url = "github:zhaofengli/nix-homebrew";

  inputs.fff.url = "github:dmtrKovalenko/fff";

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.modules
        inputs.nix-wrapper-modules.flakeModules.wrappers
        (inputs.import-tree ./modules)
      ];
      systems = [ "aarch64-darwin" ];
    };
}
