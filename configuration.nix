{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./nixos/modules/boot.nix
    ./nixos/modules/system.nix
    ./nixos/modules/desktop.nix
    ./nixos/modules/security.nix
    ./nixos/modules/users.nix
    ./nixos/modules/packages.nix
  ];
}
