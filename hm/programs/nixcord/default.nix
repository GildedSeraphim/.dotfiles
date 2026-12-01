{pkgs, ...}:
{
  programs.nixcord = {
    enable = true;
    discord.enable = false;
    legcord = {
      enable = true;
      vencord.enable = true;
      settings = {
        channel = "stable";
        tray = "dynamic";
        minimizeToTray = false;
        doneSetup = true;
      };
    };
  };
}
