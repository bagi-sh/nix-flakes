# Interactive session configuration
if status is-interactive
    alias ls="eza -a --icons=always"
    clear
    fastfetch
    starship init fish | source
end
