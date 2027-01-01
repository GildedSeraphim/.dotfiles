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
  opt.services.waybar.enable = false;
  opt.lock.hyprlock.enable = true;
}
