{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/boot.nix
    ../../modules/networking.nix
    ../../modules/locale.nix
    ../../modules/desktop.nix
    ../../modules/audio.nix
    ../../modules/users.nix
    ../../modules/packages.nix
  ];

  # TODO: 원본 파일엔 "26.05"로 되어 있었는데 이건 존재하지 않는 릴리즈 번호.
  # 실제로 처음 설치했을 때의 NixOS 버전(예: 24.05, 24.11, 25.05 등)으로
  # 맞춰야 함. /etc/nixos/configuration.nix 원본에서 확인 후 수정할 것.
  system.stateVersion = "26.05";
}
