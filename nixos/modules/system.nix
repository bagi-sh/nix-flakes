{ pkgs, ... }:

{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  swapDevices = [ {
    device = "/var/lib/swapfile";
    size = 4096;
  } ];
  
  nix = {
    settings = {
      cores = 1;
      max-jobs = 1;
      auto-optimise-store = true;
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 5d";
   };
  };
  time.timeZone = "America/Bahia";
  i18n.defaultLocale = "pt_BR.UTF-8";

  services.xserver.xkb = {
    layout = "br-abnt2";
    variant = "";
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    font-awesome
  ];

  system.stateVersion = "26.05";
}
