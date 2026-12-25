cmds:

install determinate nix:

https://docs.determinate.systems/#install-determinate-nix

clone the repo:
`nix run nixpkgs#git -- clone https://github.com/maximusdionyssopoulos/dotfiles`

build & activate:
`sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake .#<host>`

after first build:
` sudo darwin-rebuild switch --flake .#<host `
