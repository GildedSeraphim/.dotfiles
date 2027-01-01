{ pkgs, config, lib, ... }:
{
  home.packages = with pkgs; [
    qt6.qtmultimedia
    ffmpeg
    cava
    easyeffects
    libnotify
    grim
    gpu-screen-recorder
    sound-theme-freedesktop
    papirus-icon-theme
  ];
  programs.quickshell = {
    enable = true;
  };
}
