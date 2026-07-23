if test -f ~/.config/fish/aliases.fish
  source ~/.config/fish/aliases.fish
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -x EDITOR nvim

set fish_greeting 

starship init fish | source


# Added by Antigravity CLI installer
set -gx PATH "/Users/ctimm/.local/bin" $PATH
