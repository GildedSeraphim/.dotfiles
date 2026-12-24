{
  pkgs,
  config,
  nix-colors,
  inputs,
  ...
}:
let
  theme = "evergarden";
  #th = "${pkgs.base16-schemes}/share/themes/${theme}.yaml";
  th = "${./evergarden.yaml}";
  wallpaper = ./wal/orbs.jpg;
  dotmatrix = pkgs.callPackage ./dotmatrix-font.nix { };
in
{
  imports = [
    nix-colors.homeManagerModules.default
  ];

  stylix.enable = true;
  stylix.polarity = "light";

  stylix.base16Scheme = "${th}";

  stylix.image = wallpaper;

  stylix.cursor.package = pkgs.banana-cursor;
  stylix.cursor.name = "Banana Red";
  stylix.cursor.size = 25;

  stylix.fonts = {
    sizes.terminal = 13;
    monospace = {
      name = "DotMatrix Mono SemiExpanded";
      package = dotmatrix;
    };
    sansSerif = {
      name = "DotMatrix Mono Expanded";
      package = dotmatrix;
    };
    serif = {
      name = "IBM Plex Serif";
      package = pkgs.ibm-plex;
    };
  };

  stylix.targets = {
    hyprlock.enable = false;
    spicetify.enable = false;
    tmux.enable = true;
    zen-browser.profileNames = [ "default" ];
    nixvim.enable = true;
  };

  xdg.configFile."nvim/lua/stylix_palette.lua".text =
  with config.lib.stylix.colors.withHashtag; ''
    return {
      base00 = "${base00}", base01 = "${base01}", base02 = "${base02}", base03 = "${base03}",
      base04 = "${base04}", base05 = "${base05}", base06 = "${base06}", base07 = "${base07}",
      base08 = "${base08}", base09 = "${base09}", base0A = "${base0A}", base0B = "${base0B}",
      base0C = "${base0C}", base0D = "${base0D}", base0E = "${base0E}", base0F = "${base0F}",
    }
  '';

  colorScheme = {
    slug = "${theme}";
    name = "${theme}";
    author = "idk man";
    palette = with config.lib.stylix.colors; {
      base00 = "#${base00}";
      base01 = "#${base01}";
      base02 = "#${base02}";
      base03 = "#${base03}";
      base04 = "#${base04}";
      base05 = "#${base05}";
      base06 = "#${base06}";
      base07 = "#${base07}";
      base08 = "#${base08}";
      base09 = "#${base09}";
      base0A = "#${base0A}";
      base0B = "#${base0B}";
      base0C = "#${base0C}";
      base0D = "#${base0D}";
      base0E = "#${base0E}";
      base0F = "#${base0F}";
    };
  };
}
