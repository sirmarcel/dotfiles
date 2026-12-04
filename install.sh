#!/usr/bin/env bash
# Set up fish, fzf, gh, fresh (editor), emde (markdown reader) and some Rust
# CLI tools (eza, fd, bat, zoxide, btm, delta), and link config files into $HOME.
#
# - Linux dev machines: can run automatically on every start (e.g. from a
#   dotfiles hook). Tools are downloaded into ~/.local/bin, which should be in
#   a persistent home directory. No sudo needed.
# - macOS: tools come from Homebrew, which must already be installed (emde is
#   downloaded into ~/.local/bin, as on Linux). Ghostty
#   starts fish; chsh is optional (printed at the end).
#
# Safe to run repeatedly: anything already installed or linked is left alone.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN="$HOME/.local/bin"

# Pinned versions for the Linux downloads. Bump these to upgrade (delete the
# old binary from ~/.local/bin first, since existing installs are skipped).
FISH_VERSION=4.9.3
FZF_VERSION=0.75.0
GH_VERSION=2.106.0
FRESH_VERSION=0.5.10
EZA_VERSION=0.23.5
FD_VERSION=10.5.2
BAT_VERSION=0.27.0
ZOXIDE_VERSION=0.10.0
BOTTOM_VERSION=0.15.0
DELTA_VERSION=0.23.0
# emde has no Homebrew formula, so this one is a pinned download on macOS too.
EMDE_VERSION=0.1.4

log() { printf '\033[1;34m[dotfiles]\033[0m %s\n' "$*"; }

# Download emde (markdown reader) for target triple $1 into ~/.local/bin,
# checking the archive against the checksum published with the release.
install_emde() {
  local name="emde-$EMDE_VERSION-$1" tmp want got
  local url="https://github.com/jonkhler/emde/releases/download/v$EMDE_VERSION"
  [ -x "$BIN/emde" ] && return
  log "installing emde $EMDE_VERSION"
  mkdir -p "$BIN"
  tmp="$(mktemp -d "${TMPDIR:-/tmp}/dotfiles.XXXXXX")"
  curl -fsSL -o "$tmp/$name.tar.gz" "$url/$name.tar.gz"
  want="$(curl -fsSL "$url/$name.tar.gz.sha256" | awk '{print $1}')"
  if command -v sha256sum >/dev/null 2>&1; then
    got="$(sha256sum "$tmp/$name.tar.gz" | awk '{print $1}')"
  else
    got="$(shasum -a 256 "$tmp/$name.tar.gz" | awk '{print $1}')"
  fi
  if [ -z "$want" ] || [ "$want" != "$got" ]; then
    rm -rf "$tmp"
    log "emde checksum mismatch, not installing"
    exit 1
  fi
  tar -xz -C "$tmp" -f "$tmp/$name.tar.gz"
  mv "$tmp/$name/emde" "$BIN/emde"
  mkdir -p "$HOME/.config/fish/completions"
  cp "$tmp/$name/completions/emde.fish" "$HOME/.config/fish/completions/emde.fish"
  rm -rf "$tmp"
}

# Symlink $1 (in this repo) to $2. An existing real file is moved aside first.
link() {
  local src="$DOTFILES/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    log "backing up $dst -> $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -s "$src" "$dst"
  log "linked $dst"
}

# Download tarball $3 and put its member $2 into $BIN as $1, unless present.
fetch_bin() {
  local name="$1" member="$2" url="$3" tmp
  [ -x "$BIN/$name" ] && return
  log "installing $name"
  tmp="$(mktemp -d "${TMPDIR:-/tmp}/dotfiles.XXXXXX")"
  curl -fsSL "$url" | tar -xz -C "$tmp" "$member"
  mv "$tmp/$member" "$BIN/$name"
  rm -rf "$tmp"
}

install_linux() {
  local arch fish_arch go_arch tmp
  arch="$(uname -m)"
  case "$arch" in
    x86_64) fish_arch=x86_64; go_arch=amd64 ;;
    aarch64 | arm64) fish_arch=aarch64; go_arch=arm64 ;;
    *) log "unsupported architecture: $arch"; exit 1 ;;
  esac
  mkdir -p "$BIN"

  if [ ! -x "$BIN/fish" ]; then
    log "installing fish $FISH_VERSION"
    curl -fsSL "https://github.com/fish-shell/fish-shell/releases/download/$FISH_VERSION/fish-$FISH_VERSION-linux-$fish_arch.tar.xz" |
      tar -xJ -C "$BIN" fish
  fi

  if [ ! -x "$BIN/fzf" ]; then
    log "installing fzf $FZF_VERSION"
    curl -fsSL "https://github.com/junegunn/fzf/releases/download/v$FZF_VERSION/fzf-$FZF_VERSION-linux_$go_arch.tar.gz" |
      tar -xz -C "$BIN" fzf
  fi

  if [ ! -x "$BIN/fresh" ]; then
    log "installing fresh $FRESH_VERSION"
    curl -fsSL "https://github.com/sinelaw/fresh/releases/download/v$FRESH_VERSION/fresh-editor-$fish_arch-unknown-linux-musl.tar.gz" |
      tar -xz -C "$BIN" --strip-components=1 "fresh-editor-$fish_arch-unknown-linux-musl/fresh"
  fi

  # Rust CLI tools. eza and delta have no aarch64 musl build, so use gnu there.
  local t="$fish_arch-unknown-linux-musl" delta_t
  fetch_bin eza ./eza "https://github.com/eza-community/eza/releases/download/v$EZA_VERSION/eza_$fish_arch-unknown-linux-gnu.tar.gz"
  fetch_bin fd "fd-v$FD_VERSION-$t/fd" "https://github.com/sharkdp/fd/releases/download/v$FD_VERSION/fd-v$FD_VERSION-$t.tar.gz"
  fetch_bin bat "bat-v$BAT_VERSION-$t/bat" "https://github.com/sharkdp/bat/releases/download/v$BAT_VERSION/bat-v$BAT_VERSION-$t.tar.gz"
  fetch_bin zoxide zoxide "https://github.com/ajeetdsouza/zoxide/releases/download/v$ZOXIDE_VERSION/zoxide-$ZOXIDE_VERSION-$t.tar.gz"
  fetch_bin btm btm "https://github.com/ClementTsang/bottom/releases/download/$BOTTOM_VERSION/bottom_$t.tar.gz"
  case "$fish_arch" in
    x86_64) delta_t="$t" ;;
    *) delta_t="$fish_arch-unknown-linux-gnu" ;;
  esac
  fetch_bin delta "delta-$DELTA_VERSION-$delta_t/delta" "https://github.com/dandavison/delta/releases/download/$DELTA_VERSION/delta-$DELTA_VERSION-$delta_t.tar.gz"

  install_emde "$fish_arch-unknown-linux-gnu"

  # The system may already ship gh; only install our own if there is none.
  if ! command -v gh >/dev/null 2>&1 && [ ! -x "$BIN/gh" ]; then
    log "installing gh $GH_VERSION"
    tmp="$(mktemp -d "${TMPDIR:-/tmp}/dotfiles.XXXXXX")"
    curl -fsSL "https://github.com/cli/cli/releases/download/v$GH_VERSION/gh_${GH_VERSION}_linux_$go_arch.tar.gz" |
      tar -xz -C "$tmp"
    mv "$tmp/gh_${GH_VERSION}_linux_$go_arch/bin/gh" "$BIN/gh"
    rm -rf "$tmp"
  fi

  # chsh may not be possible or persistent, so hand interactive bash over to fish
  # instead. Appended to (not replacing) ~/.bashrc, which other tools may also manage.
  if ! grep -q '>>> dotfiles: start fish' "$HOME/.bashrc" 2>/dev/null; then
    log "adding fish hand-off to ~/.bashrc"
    cat "$DOTFILES/bash/fish-handoff.bash" >>"$HOME/.bashrc"
  fi

  FISH="$BIN/fish"
}

install_macos() {
  local b
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$b" ]; then eval "$("$b" shellenv)"; break; fi
  done
  if ! command -v brew >/dev/null 2>&1; then
    log "Homebrew is not installed. Install it from https://brew.sh, then re-run this script."
    exit 1
  fi
  local pkg
  for pkg in fish fzf gh fresh-editor eza fd bat zoxide bottom git-delta; do
    brew list --formula "$pkg" >/dev/null 2>&1 || brew install "$pkg"
  done
  # Fallback font for the terminal (see ghostty/config.ghostty).
  brew list --cask font-julia-mono >/dev/null 2>&1 || brew install --cask font-julia-mono
  case "$(uname -m)" in
    arm64) install_emde aarch64-apple-darwin ;;
    *) install_emde x86_64-apple-darwin ;;
  esac
  FISH="$(brew --prefix)/bin/fish"
}

case "$(uname -s)" in
  Linux) install_linux ;;
  Darwin) install_macos ;;
  *) log "unsupported OS: $(uname -s)"; exit 1 ;;
esac

# --- config files -----------------------------------------------------------
link fish/config.fish "$HOME/.config/fish/config.fish"
link fish/fish_plugins "$HOME/.config/fish/fish_plugins"
for f in "$DOTFILES"/fish/functions/*.fish; do
  [ -e "$f" ] || continue
  link "fish/functions/$(basename "$f")" "$HOME/.config/fish/functions/$(basename "$f")"
done
if [ "$(uname -s)" = Darwin ]; then
  link ghostty/config.ghostty "$HOME/.config/ghostty/config.ghostty"
fi
link tmux/tmux.conf "$HOME/.tmux.conf"

# Claude Code: link our commands, and import the shared instructions from
# ~/.claude/CLAUDE.md. That file is appended to, never replaced: it also holds
# machine-specific instructions that do not belong in this repo.
for f in "$DOTFILES"/claude/commands/*.md; do
  [ -e "$f" ] || continue
  link "claude/commands/$(basename "$f")" "$HOME/.claude/commands/$(basename "$f")"
done
link claude/global.md "$HOME/.claude/dotfiles.md"
if ! grep -qxF '@~/.claude/dotfiles.md' "$HOME/.claude/CLAUDE.md" 2>/dev/null; then
  log "importing shared instructions from ~/.claude/CLAUDE.md"
  printf '\n@~/.claude/dotfiles.md\n' >>"$HOME/.claude/CLAUDE.md"
fi

# Include our git settings without replacing ~/.gitconfig, which other tools and
# gh also write to (credential helpers etc.).
if ! git config --global --get-all include.path 2>/dev/null | grep -qxF "$DOTFILES/git/gitconfig"; then
  git config --global --add include.path "$DOTFILES/git/gitconfig"
  log "included git/gitconfig from ~/.gitconfig"
fi

# --- fish plugins (fisher, hydro, fzf.fish) ---------------------------------
if ! "$FISH" -c 'type -q fisher; and type -q fzf_configure_bindings' 2>/dev/null; then
  log "installing fisher and plugins"
  "$FISH" -c 'curl -fsSL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher update'
fi
# fisher reports success even when downloads fail, so check for ourselves.
if ! "$FISH" -c 'type -q fisher; and type -q fzf_configure_bindings' 2>/dev/null; then
  log "WARNING: fish plugins did not install. Retry with: fish -c 'fisher update'"
fi

# --- done -------------------------------------------------------------------
if [ "$(uname -s)" = Darwin ] && [ "${SHELL:-}" != "$FISH" ]; then
  log "Ghostty starts fish directly. To also make fish your login shell (needs admin), run once:"
  log "  grep -qxF $FISH /etc/shells || echo $FISH | sudo tee -a /etc/shells; chsh -s $FISH"
fi
log "done"
