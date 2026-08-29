{ config, pkgs, ... }:

{
  # rEFInd 사용 중 - systemd-boot/grub 둘 다 비활성화 상태 유지
  boot.loader.grub.enable = false;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;
}
