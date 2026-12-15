{inputs, pkgs, ...}:
{
  imports = [ inputs.eacnix.nixosModules.default ];
  
  programs.nix-ld.enable = true;

  boot.kernelParams = [ "sysctl.kernel.kexec_load_disabled=1" ];

  systemd.tmpfiles.rules = [
    "d /usr/lib/systemd/system 0755 root root -"
    "d /usr/local/bin 0755 root root -"
  ];

  eacnix = {
    enable = true;
    boot.addToBootOrder = true;
    vendor = "bazzite";
    nvidia = {
      enable = true;
      flavor = "open";
    };
  };
}
