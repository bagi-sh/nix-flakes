{ pkgs, ... }:

{
  users.users."bagi" = {
    isNormalUser = true;
    description = "bagi";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    shell = pkgs.fish;
    packages = with pkgs; [];
  };
}
