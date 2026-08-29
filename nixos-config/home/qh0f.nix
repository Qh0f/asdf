{ config, pkgs, ... }:

{
  home.username = "qh0f";
  home.homeDirectory = "/home/qh0f";
  home.stateVersion = "26.05"; # configuration.nix의 stateVersion과 맞출 것

  # dotfiles 폴더를 ~/.config 아래로 심볼릭 링크.
  # 파일을 직접 수정해도 바로 반영됨 (recursive = true 덕분에 폴더 통째로 링크).
  xdg.configFile = {
    "hypr"    = { source = ../dotfiles/hypr;    recursive = true; };
    "waybar"  = { source = ../dotfiles/waybar;  recursive = true; };
    "rofi"    = { source = ../dotfiles/rofi;    recursive = true; };
    "kitty"   = { source = ../dotfiles/kitty;   recursive = true; };
    "swaync"  = { source = ../dotfiles/swaync;  recursive = true; };
    "wal/templates" = { source = ../dotfiles/wal/templates; recursive = true; };
    # starship.toml은 폴더가 아니라 파일이라 문법이 다름
  };
 programs.zsh = {
   enable = true;
   shellAliases = {
     nrs = "cd ~/nixos-config && sudo nixos-rebuild switch --flake ~/nixos-config#desktop";
   };
   initExtra = ''
     nup() {
       local msg="''${1:-update something}"
       cd ~/nixos-config
       git add -A
       git commit -m "$msg"
       sudo nixos-rebuild switch --flake ~/nixos-config#desktop
       cd
     }
nupa() {
  local msg="''${1:-update flake}"
  cd ~/nixos-config
  nix flake update
  git add -A
  git commit -m "$msg"
  sudo nixos-rebuild switch --flake ~/nixos-config#desktop
  cd
}
   '';
 };

  programs.home-manager.enable = true;

  programs.starship = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../dotfiles/starship/starship.toml);
  };
}
