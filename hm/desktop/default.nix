{ ... }:
{
  imports = [
    ./hyprland
    ./bar
    ./hyprlock
    ./xdg
    ./test
    ./quickshell
  ];
  opt.services.waybar.enable = true;
  opt.lock.hyprlock.enable = true;
}
