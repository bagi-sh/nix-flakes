# Interactive session configuration
if status is-interactive
    alias ls="eza -a --icons=always"
    starship init fish | source
    clear
end
