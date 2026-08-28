{ config, pkgs, ... }:

{
  home.username = "bagi";
  home.homeDirectory = "/home/bagi";
  home.stateVersion = "24.05";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    discord
    ripgrep
    git-lfs
    spotatui
    go
  ];

  home.sessionVariables = {
    STARSHIP_CONFIG = "/home/bagi/.config/themes/active/starship.toml";
  };

  home.sessionPath = [
    "$HOME/dotfiles/bin"
  ];

xdg.configFile = {
    "niri".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/niri;
    "foot".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/foot;
    "fish".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/fish;
    "waybar".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/waybar;
    "nvim".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/nvim;
    "tmux".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/tmux;
    "wofi".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/wofi;
    "swaync".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/swaync;
    # Adicione outras pastas que estiverem dentro do seu dotconfig:
    # "foot".source = config.lib.file.mkOutOfStoreSymlink /home/bagi/dotfiles/dotconfig/foot;
  };
}
