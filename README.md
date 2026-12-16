# dotfiles

fish (hydro prompt, fzf.fish) + fzf + gh + [fresh](https://getfresh.dev) + [emde](https://github.com/jonkhler/emde) + eza, fd, bat, zoxide, btm, [delta](https://github.com/dandavison/delta) (+ Ghostty on macOS), for Linux dev machines and Macs.

**This repo is public. Never commit tokens, keys or other secrets.** Put
machine-specific or private settings in `~/.config/fish/local.fish`, which is
sourced by `config.fish` and ignored by git.

`install.sh` links the fish config, installs fish plugins with fisher, and
installs fish, fzf, gh, fresh, eza, fd, bat, zoxide, btm and delta in one of two ways
(emde is a pinned, checksum-verified download into `~/.local/bin` on both):

| Machine | Tools | Switching to fish |
| --- | --- | --- |
| Linux (no root) | pinned downloads into `~/.local/bin` (no sudo) | block at the end of `~/.bashrc` (bypass with `NO_FISH=1 bash`) |
| Mac | `brew install` (Homebrew must be installed) | Ghostty starts fish (`ghostty/config.ghostty`); `chsh` optional (needs admin) |

## Linux

Clone the repo and run `install.sh`, or point your dev environment's dotfiles
feature at this repo so it runs on every start. Tools go into `~/.local/bin`,
so no root is needed.

## macOS

Install [Homebrew](https://brew.sh) first, then:

```sh
git clone git@github.com:sirmarcel/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

## Git identity

Set once per machine. This writes to `~/.gitconfig`, not to this repo:

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

## Shell cheat sheet

- `z <dir>` jumps to a frequently used directory, `zi` picks one with fzf (zoxide).
- Ctrl-R history, Ctrl-Alt-F files, Ctrl-Alt-L git log, Ctrl-Alt-S git status, Ctrl-V variables, Ctrl-Alt-P processes (fzf.fish).
- `ls`/`ll`/`la`/`tree` are eza; git abbrs `gst gd ga gc gp gl gco`; `cd.. N` goes up N levels.
- `git diff`/`show`/`log -p` are rendered by delta (word-level highlights); `n`/`N` jump between files. For two columns: `git -c delta.side-by-side=true diff`.

## Layout

| Path | Linked to |
| --- | --- |
| `fish/config.fish` | `~/.config/fish/config.fish` |
| `fish/fish_plugins` | `~/.config/fish/fish_plugins` (fisher plugin list) |
| `fish/functions/*.fish` | `~/.config/fish/functions/` (your own commands) |
| `git/gitconfig` | included from `~/.gitconfig` |
| `tmux/tmux.conf` | `~/.tmux.conf` |
| `ghostty/config.ghostty` | `~/.config/ghostty/config.ghostty` (macOS only) |
| `macos/` | not linked; manual Mac setup (keyboard layout), see `macos/README.md` |

To add a command, create `fish/functions/<name>.fish` and re-run `install.sh`.
To add a fish plugin, run `fisher install <owner/repo>`, which records it in
`fish/fish_plugins`.
