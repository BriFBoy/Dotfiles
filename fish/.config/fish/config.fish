if status is-interactive
    # Installs Starship if not install
    if not type -q starship
        echo "Starship not found"
        curl -sS https://starship.rs/install.sh | sh
    end
end
# Add ~/.local/bin to PATH
if test -d ~/.local/bin
    if not contains -- ~/.local/bin $PATH
        set -p PATH ~/.local/bin
    end
end

## Eye candy
# overwrites the fish greeting
function fish_greeting
    fastfetch
end

# Sources the Pywal colors
if test -f ~/.cache/wal/colors.fish
    source ~/.cache/wal/colors.fish
end

# Custom keybinds
bind \cy accept-autosuggestion

## Useful function
function backup --argument filename
    cp $filename $filename.bak
end

# Copy DIR1 DIR2
function copy
    set count (count $argv | tr -d \n)
    if test "$count" = 2; and test -d "$argv[1]"
        set from (echo $argv[1] | trim-right /)
        set to (echo $argv[2])
        command cp -r $from $to
    else
        command cp $argv
    end
end

## Useful aliases
# Replace ls with eza
alias ls='eza -al --color=always --group-directories-first --icons=always' # preferred listing
alias la='eza -a --color=always --group-directories-first --icons=always' # all files and dirs
alias ll='eza -l --color=always --group-directories-first --icons=always' # long format
alias lt='eza -aT --color=always --group-directories-first --icons=always' # tree listing
alias l.="eza -a | grep -e '^\.'" # show only dotfiles

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

# Enables Starship
starship init fish | source
enable_transience

# opencode
fish_add_path $HOME/.opencode/bin

fish_add_path $HOME/.spicetify

# Added by get-aspire-cli.sh
fish_add_path $HOME/.aspire/bin

if type -q mise
    mise activate fish | source
end
