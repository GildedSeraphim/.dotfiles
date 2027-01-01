{
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:
let
   reaperfm =
     pkgs.runCommand "reaper" {
       buildInputs = [pkgs.makeWrapper];
     } ''
       mkdir $out
       # Link every top-level folder from pkgs.hello to our new target
       ln -s ${pkgs.reaper}/* $out
       # Except the bin folder
       rm $out/bin
       mkdir $out/bin
       # We create the bin folder ourselves and link every binary in it
       ln -s ${pkgs.reaper}/bin/* $out/bin
       # Except the hello binary
       rm $out/bin/reaper
       # Because we create this ourself, by creating a wrapper
       makeWrapper ${pkgs.reaper}/bin/reaper $out/bin/reaper \
         --set GDK_BACKEND x11 \
     '';
in
{
  home.username = "sn";
  home.homeDirectory = "/home/sn";

  imports = [
    ./hm
    ./scripts.nix
    ./stylix.nix
    inputs.zen.homeModules.beta
  ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "GildedSeraphim";
      user.email = "snathani@protonmail.com";
      init.defaultBranch = "main";
    };
  };
  programs.gh.enable = true;

  home.stateVersion = "24.05"; # Please read the comment before changing.

  nixpkgs.config.allowUnfree = true;

  home.packages =
    (with pkgs; [
      lazygit
      gimp
      tree
      hyprcursor
      brightnessctl
      pavucontrol
      wget
      steam-run
      zip
      unzip
      mangohud
      protonup-qt
      protontricks
      vlc
      fzf
      #      renderdoc
      libreoffice
      qalculate-gtk
      imagemagick
      nsxiv

      nautilus

      #zotero
      calibre

      wine
      winetricks
      glibc
      appimage-run

      # icons
      adwaita-icon-theme
      hicolor-icon-theme

      teams-for-linux
      chromium

      obs-studio

      krita
      obsidian

      deadlock-mod-manager
      pom
      scope-tui

      wtype
      tree-sitter
      reaperfm
      kuro
      
      kew
      kitty

      (pkgs.symlinkJoin {
        name = "davinci-resolve-xcb";
        paths = [ pkgs.davinci-resolve ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/davinci-resolve --set QT_QPA_PLATFORM xcb
        '';
      })
    ])
    ++ (with pkgs-unstable; [
      nix-output-monitor
      nix-tree
    ]);

  fonts.fontconfig.enable = true;
  programs.home-manager.enable = true;

  services.udiskie.enable = true;

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
    profiles.default = {
      sine.enable = true;
      sine.mods = [
        "Unfold-Zen"
      ];
    };
  };
}
