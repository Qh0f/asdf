{ config, pkgs, ... }:

{
  # NOTE: 원본 파일엔 services.xserver.desktopManager.xfce.enable = true 도
  # 같이 켜져 있었음. Hyprland만 쓸 거라 XFCE는 제거함.
  services.xserver.enable = true;

  programs.hyprland.enable = true;
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # 로그인 화면(디스플레이 매니저)이 아직 설정 안 되어 있음.
  # Hyprland는 보통 greetd + tuigreet 조합을 많이 씀. 예시:
  # services.greetd = {
  #   enable = true;
  #   settings.default_session.command =
  #     "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd Hyprland";
  # };
}
