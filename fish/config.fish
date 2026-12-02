# PATH -----------------------------------------------------------------------
fish_add_path -g ~/.local/bin
for brew in /opt/homebrew/bin/brew /usr/local/bin/brew
    if test -x $brew
        $brew shellenv fish | source
        break
    end
end

# Some machines use mise; its bash hook doesn't carry
# over to fish, so activate it here too.
if type -q mise
    mise activate fish | source
end

# Interactive ----------------------------------------------------------------
if status is-interactive
    set -g fish_greeting

    # fzf key bindings: Ctrl-R history, Ctrl-T files, Alt-C cd
    if type -q fzf
        fzf --fish | source
    end
end

# Machine-specific settings and secrets: not in git.
if test -f ~/.config/fish/local.fish
    source ~/.config/fish/local.fish
end
