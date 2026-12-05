{pkgs, lib, inputs, ...}:
{
  imports = [inputs.lanzaboote.nixosModules.lanzaboote];
  environment.systemPackages = with pkgs ;[
    sbctl
  ];

  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    autoGenerateKeys.enable = true;
    autoEnrollKeys = {
      enable = true;
      autoReboot = true;
    }; 

    # Measured Boot
    configurationLimit = 4;
    measuredBoot = {
      enable = true;
      pcrs = [ 0 4 7 ];
    };
  };
}
