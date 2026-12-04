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

# Ghostty shows true colour, but COLORTERM (how programs learn that) does not
# survive ssh, so programs on a remote machine fall back to 256 colours.
if not set -q COLORTERM; and test "$TERM" = xterm-ghostty
    set -gx COLORTERM truecolor
end

# Claude Code drops to 256 colours inside tmux unless told otherwise. Our tmux
# passes true colour through (see tmux/tmux.conf).
set -gx CLAUDE_CODE_TMUX_TRUECOLOR 1

# Interactive ----------------------------------------------------------------
if status is-interactive
    set -g fish_greeting

    # hydro prompt (plugin, see fish_plugins)
    set -g hydro_symbol_prompt ⤳
    set -g hydro_multiline true
    set -g hydro_symbol_git_dirty " ◍"

    # fzf key bindings come from the fzf.fish plugin (see fish_plugins):
    # Ctrl-R history, Ctrl-Alt-F files, Ctrl-Alt-L git log, Ctrl-Alt-S git
    # status, Ctrl-V variables, Ctrl-Alt-P processes.

    # z <dir> jumps by frecency, zi picks with fzf
    if type -q zoxide
        zoxide init fish | source
    end

    abbr --add gco git checkout
    abbr --add gst git status
    abbr --add gd git diff
    abbr --add ga git add
    abbr --add gc git commit
    abbr --add gp git push
    abbr --add gl git pull

    if type -q eza
        alias l eza
        alias ls eza
        alias ll "eza --long --git --header"
        alias la "eza --long --git --header --all"
        alias tree "eza --tree --long"
    end
end

# `cd.. 3` goes up three directories.
function cd..
    for i in (seq $argv[1])
        cd ..
    end
end

# Machine-specific settings and secrets: not in git.
if test -f ~/.config/fish/local.fish
    source ~/.config/fish/local.fish
end
