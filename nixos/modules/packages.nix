{ pkgs, inputs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # Flake Inputs
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    # inputs.spotatui.packages.${pkgs.stdenv.hostPlatform.system}.default
    
    # Wayland & Desktop Services
    waybar
    wofi
    swaynotificationcenter
    blueman
    bluez
    awww
    wl-clipboard
    cliphist
    wtype
    brightnessctl
    playerctl
    pavucontrol
    networkmanagerapplet
    adwaita-icon-theme
    wlogout
    xwayland
    xwayland-satellite
    wf-recorder
    hyprlock
    swayidle

    # Terminals & Shells
    foot
    fish
    starship

    # CLI Tools
    gcc
    gnumake
    cmake
    rustc
    cargo
    jdk17
    git
    wget
    curl
    unzip
    eza
    bat
    yazi
    android-tools
    cava
    peaclock
    tmux
    pipes
    fastfetch

    # Editors & Viewers
    neovim
    imv
    nautilus
    zathura
    mpv
    fzf
    kdePackages.dolphin

    # Applications
    obsidian
    qemu
    psst

    # Fonts & LaTeX
    nerd-fonts.jetbrains-mono
    font-awesome
    texlive.combined.scheme-medium
  ];
}
