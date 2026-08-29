{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # 기본
    git
    wget
    curl
    unzip
    file
    tree
    less

    # 터미널
    kitty
    zsh
    starship
    neovim
    vim
    nano
    btop
    fastfetch

    # 개발
    gcc
    gnumake
    cmake
    go
    python3
    jdk25
    zig

    # GUI
    firefox
    chromium
    thunar
    thunar-volman
    efibootmgr
    file-roller
    thunar-archive-plugin
    gvfs
    mousepad
    pavucontrol
    mpv

    # 게임
    prismlauncher

    # 가상화
    qemu
    virt-manager
    virt-viewer

    # 캡처
    obs-studio

    # Hyprland
    hyprland
    hyprpaper
    waybar
    rofi
    mako
    swaynotificationcenter
    imagemagick

    # Wayland 유틸
    grim
    slurp
    wl-clipboard
    wf-recorder
    wev

    # dots 의존성
    playerctl
    brightnessctl
    cava
    libnotify
    python3Packages.pywal
  ];

  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    noto-fonts-cjk-sans
  ];

  services.flatpak.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  programs.steam.enable = true;
    # 1. 윈도우/외장하드 파일 시스템(NTFS, exFAT) 지원
  boot.supportedFilesystems = [ "ntfs" "exfat" ];
  # 2. GUI 파일 관리자용 자동 마운트 데몬(udisks2) 활성화
  services.udisks2.enable = true;
  services.gvfs.enable = true;
}

