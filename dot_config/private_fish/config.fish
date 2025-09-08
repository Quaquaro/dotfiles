if test -f ~/.config/fish/aliases.fish
  source ~/.config/fish/aliases.fish
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -x EDITOR nvim

starship init fish | source
