{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = false;
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = false;
  boot.loader.grub.useOSProber = true;
  boot.loader.grub.device = "/dev/sda";
  boot.extraModprobeConfig = ''
    options btusb enable_autosuspend=N reset=1
  '';
  boot.kernelPackages = pkgs.linuxPackages_latest;
}
