{ config, pkgs, ... }:
{
  services.printing.enable = true;

  programs.zsh.enable = true;   # 시스템에 zsh 등록 (필수)

  users.users."qh0f" = {
    isNormalUser = true;
    description = "Qh0f";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;            # 로그인 쉘을 zsh로 지정
    packages = with pkgs; [
      # thunderbird
    ];
  };
  programs.firefox.enable = true;
}
