{pkgs, ...}:
{
  programs.nixcord = {
    enable = true;
    legcord = {
      enable = true;
      settings = {
        channel = "stable";
        tray = "dynamic";
        minimizeToTray = false;
        doneSetup = true;
      };
    };
  };
}
