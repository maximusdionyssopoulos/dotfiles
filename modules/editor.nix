{ inputs, ... }:
{
  flake.wrappers.neovim =
    { pkgs, wlib, ... }:
    {
      imports = [ wlib.wrapperModules.neovim ];

      settings.config_directory = ../configs/nvim;

      specs.core = [
        inputs.fff.packages.${pkgs.stdenv.hostPlatform.system}.fff-nvim
      ]
      ++ (with pkgs.vimPlugins; [
        oil-nvim

        blink-lib
        blink-cmp

        nvim-lspconfig
        nvim-treesitter.withAllGrammars
        nvim-ts-autotag
        vim-endwise
        ts-comments-nvim

        conform-nvim

        nvim-surround
        mini-pairs
        mini-indentscope

        vim-fugitive
        gitsigns-nvim

        vim-test
      ]);
    };
}
