{pkgs, ... }:

{
  programs.niri.enable = true;
  services.flatpak.enable = true;
  #programs.adb.enable = true;
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    script = ''
      ${pkgs.flatpak}/bin/flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo '';
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Enable = "Source,Sink,Media,Socket";
        Disable = "Headset,Gateway";
        FastConnectable = "true";
      };
    };
  };

  services.blueman.enable = true;
  services.displayManager.ly.enable = true;
  programs.fish.enable = true;
  programs.kdeconnect.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
    jack.enable = true;
  };

  virtualisation.docker.enable = true;
}
