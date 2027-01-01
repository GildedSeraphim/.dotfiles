{
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:
{
  imports = [
    #./hardware/desktop
#./hardware/desktop/nvidia.nix
#./hardware/desktop/hardware-configuration.nix
    ./settings.nix
    ./fonts.nix
    ./hyprland.nix
    ./network.nix
    ./audio.nix
    ./hardware/proart
  ];
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
    bash
    zlib
    nss
    openssl
    curl
    expat
    envfs
    virt-manager
    virt-viewer
    virtiofsd
  ];

  # packageOverrides = pkgs-unstable: {
  #  alpaca = pkgs-unstable.alpaca.override{
  #    ollama = pkgs-unstable.ollama-cuda;
  #  };
  #};

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.nvidia.acceptLicense = true;
  programs.droidcam.enable = true;
  services.usbmuxd.enable = true;
  environment.systemPackages =
    (with pkgs; [
      wireguard-tools
      #     inputs.erosanix.packages."${pkgs.system}".foobar2000
      #inputs.erosanix.packages."${pkgs.system}".nvidia-offload
      nix-ld
      envfs
      calf
      qjackctl
      easyeffects
      alejandra
      nixd
      lm_sensors
      lact
      acpi
      nvtopPackages.full
      parted
      steamcmd
      fh
      libnotify
      libgpg-error
    ])
    ++ (with pkgs-unstable; [
      #ollama-cuda
    ]);

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  programs.tack.enable = true;
  disabledModules = [ "programs/tack.nix" ];
  services.open-webui = {
    enable = false;
    #localhost/8080
  };
  hardware.opentabletdriver = {
    enable = true;
    daemon.enable = true;
  };
}
