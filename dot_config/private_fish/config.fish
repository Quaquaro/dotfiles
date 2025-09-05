if test -f ~/.config/fish/aliases.fish
  source ~/.config/fish/aliases.fish
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end

function fish_prompt
    set_color cyan
    echo -n (whoami)
    set_color normal
    echo -n '@'
    set_color yellow
    echo -n (hostname)
    set_color normal
    echo -n ':'
    set_color green
    echo -n (pwd | sed "s|$HOME|~|")
    set_color normal
    echo -n '$ '
end

set -x EDITOR nvim

