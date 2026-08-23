# Environment Variables & PATH
set -gx GIT_AUTHOR_EMAIL "alisson.alves1628@gmail.com"
set -gx GIT_COMMITTER_NAME "bagi"
set -gx GIT_COMMITTER_EMAIL "alisson.alves1628@gmail.com"
set -gx GIT_AUTHOR_NAME "bagi"

if test -d /home/bagi/.local/bin; and not contains /home/bagi/.local/bin $PATH
    set -gx PATH /home/bagi/.local/bin $PATH
end

if test -d /home/bagi/dotfiles/bin; and not contains /home/bagi/dotfiles/bin $PATH
    set -gx PATH /home/bagi/dotfiles/bin $PATH
end

set -gx STARSHIP_CONFIG "$HOME/.config/themes/active/starship.toml"
