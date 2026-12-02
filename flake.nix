{
  description = "System Flake";

#  inputs = {
#    nixos-hardware.url = "github:NixOS/nixos-hardware";
#    nixpkgs.url = "nixpkgs/nixos-unstable";
#    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
#    home-manager.url = "github:nix-community/home-manager/master";
#    home-manager.inputs.nixpkgs.follows = "nixpkgs";
#    nix-colors.url = "github:misterio77/nix-colors";
#    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
#    hyprlux.url = "github:amadejkastelic/Hyprlux";
#    stylix.url = "github:danth/stylix";
#    hyprland-plugins = {
#      url = "github:hyprwm/hyprland-plugins";
#      inputs.hyprland.follows = "hyprland";
#    };
#    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
#    xremap-flake.url = "github:xremap/nix-flake";
#    zen = {
#      url = "github:0xc000022070/zen-browser-flake";
#      inputs = {
#        nixpkgs.follows = "nixpkgs";
#        home-manager.follows = "home-manager";
#      };
#    };
#    #nixvim.url = "github:GildedSeraphim/nixvim-2";
#
#    neovim.url = "github:GildedSeraphim/nvim";
#    neovim.inputs.nixpkgs.follows = "nixpkgs";
#
#    ags.url = "github:aylur/ags";
#    sops-nix.url = "github:mic92/sops-nix";
#    nur.url = "github:nix-community/NUR";
#    apple-fonts.url = "github:Lyndeno/apple-fonts.nix";
#    asus-dialpad-driver.url = "github:asus-linux-drivers/asus-dialpad-driver";
#    hyprland-easymotion = {
#      url = "github:zakk4223/hyprland-easymotion";
#      inputs.hyprland.follows = "hyprland";
#    };
#    winapps.url = "github:winapps-org/winapps";
#    thyx.url = "github:rccyx/thyx"; # SDDM theme
#    deadlock-api-ingest.url = "github:deadlock-api/deadlock-api-ingest";
#    tack.url = "github:manic-systems/tack";
#  };

  outputs =
    {
      self,
      ...
    }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      inherit (inputs)
        nixpkgs
        home-manager
        nixpkgs-unstable
        nix-colors
        hyprland
        stylix
        nixos-hardware
        ;

      inherit (self) outputs;
      system = "x86_64-linux";
      host = "nixos";
      username = "sn";
      pkgs = import nixpkgs {
        inherit system;
        inherit host;
        inherit username;
        inherit inputs;
        config.allowUnfree = true;
        config.nvidia.acceptLicense = true;

        overlays = [
          inputs.nur.overlays.default
          (final: prev: { })
        ];
      };
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        inherit host;
        inherit username;
        inherit inputs;
        config.allowUnfree = true;
        config.nvidia.acceptLicense = true;
        overlays = [
          inputs.nur.overlays.default
          (final: prev: {
            alpaca = prev.alpaca.override {
              ollama = pkgs-unstable.ollama-cuda;
            };
            alpaca-cuda = final.alpaca;
          })
        ];
      };
      lib = nixpkgs.lib;
    in
    {
      nixosConfigurations = {
        nixos = lib.nixosSystem {
          inherit system;
          modules = [
            #nixos-hardware.nixosModules.asus-zephyrus-ga401
            ./configuration.nix
            inputs.sops-nix.nixosModules.sops
            ({ ... }: {
                  nixpkgs.overlays = [
                    inputs.asus-dialpad-driver.overlays.default
                  ];
                })
                inputs.asus-dialpad-driver.nixosModules.default
            inputs.thyx.nixosModules.default
            inputs.tack.nixosModules.default
            inputs.deadlock-api-ingest.nixosModules.default
            inputs.keydial.nixosModules.default
            { 
              services.huion-keydial-mini.enable = true;
              services.displayManager.sddm.thyx.enable = true;
              services.displayManager.sddm.wayland.enable = true;
              services.displayManager.sddm.theme = "thyx";
              services.deadlock-api-ingest = {
                enable = true;
                # IMPORTANT: Set this to the user who has Steam installed
                user = "sn";
                group = "users";
              };
            }
          ];
          specialArgs = {
            inherit hyprland;
            inherit inputs;
            inherit pkgs-unstable;
            inherit nix-colors;
          };
        };
      };

      homeConfigurations = {
        sn = home-manager.lib.homeManagerConfiguration {
          modules = [
            ./spicetify.nix
            ./home.nix
            hyprland.homeManagerModules.default
            stylix.homeModules.stylix
            inputs.spicetify-nix.homeManagerModules.default
            inputs.hyprlux.homeManagerModules.default
            #inputs.nixvim.homeManagerModule
            #inputs.nixvim.homeModules.nixvim
            #inputs.vicinae.homeManagerModules.default
            #            inputs.caelestia.homeManagerModules.default
            inputs.nixcord.homeModules.nixcord
            {
              home.packages = [
                #inputs.neovim.packages.${pkgs.system}.default
                pkgs.neovim
                pkgs.rustc
                pkgs.gcc
                inputs.winapps.packages.${system}.winapps
                inputs.winapps.packages.${system}.winapps-launcher
              ];
            }
          ];
          inherit pkgs;
          extraSpecialArgs = {
            inherit system;
            inherit username;
            inherit pkgs;
            inherit hyprland;
            inherit inputs;
            inherit pkgs-unstable;
            inherit nix-colors;
            inherit outputs;
          };
        };
      };
    };
}
