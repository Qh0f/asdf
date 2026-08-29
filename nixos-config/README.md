# nixos-config

## 적용 전 반드시 해야 할 것

1. **hardware-configuration.nix 교체** (필수, 안 하면 부팅 안 됨)
   ```
   cp /etc/nixos/hardware-configuration.nix ~/nixos-config/hosts/desktop/hardware-configuration.nix
   ```

2. **dotfiles 채워넣기**
   `dotfiles/hypr`, `dotfiles/waybar`, `dotfiles/rofi`, `dotfiles/kitty`,
   `dotfiles/swaync`, `dotfiles/wal` 폴더가 지금은 비어있음 (.gitkeep만 있음).
   기존에 쓰던 dotfiles 파일들을 이 안에 넣으면 됨.

3. **stateVersion 확인**
   `hosts/desktop/configuration.nix`와 `home/qh0f.nix`에 `25.05`로 임시로
   넣어둠. 원본 `/etc/nixos/configuration.nix`에 있던 값(처음 설치 시점 값)으로
   맞춰야 함.

## 적용 방법

```bash
sudo nixos-rebuild switch --flake ~/nixos-config#desktop
```

## 원본 대비 변경 사항

- `services.xserver.desktopManager.xfce.enable` 제거 (Hyprland와 중복)
- `neovim` 패키지 중복 항목 제거
- `GTK_IM_MODULE` / `QT_IM_MODULE` / `XMODIFIERS`를 fcitx5 기준으로 통일
- 로그인 화면(디스플레이 매니저) 미설정 상태 — `modules/desktop.nix`에
  greetd 예시 주석으로 남겨둠

## 구조

```
nixos-config/
├── flake.nix
├── hosts/desktop/
│   ├── configuration.nix       # 모듈 임포트만 담당
│   └── hardware-configuration.nix
├── modules/                    # 시스템 레벨 설정 (기능별 분리)
│   ├── boot.nix
│   ├── networking.nix
│   ├── locale.nix
│   ├── desktop.nix
│   ├── audio.nix
│   ├── users.nix
│   └── packages.nix
├── home/
│   └── qh0f.nix                 # home-manager 진입점, dotfiles 링크
└── dotfiles/
    ├── hypr/ waybar/ rofi/ kitty/ swaync/ wal/
```
