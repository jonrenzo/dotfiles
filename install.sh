#!/usr/bin/env bash
#
# Symlink the tracked dotfiles into $HOME.
#
# Existing files are moved aside with a timestamped .bak suffix, never deleted.
# Re-running the script is safe: links that already point at this repo are skipped.

set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_SUFFIX=".bak.$(date +%Y%m%d-%H%M%S)"

# Top-level entries in this repo that mirror paths under $HOME.
TOP_LEVEL=(
  .config
  .oh-my-zsh
  .local
  .zshrc
  .bashrc
  .bash_profile
  .gitconfig
)

link_file() {
  local src="$1"
  local rel="${src#"$REPO_DIR"/}"
  local dest="$HOME/$rel"

  mkdir -p -- "$(dirname -- "$dest")"

  if [[ -L "$dest" && "$(readlink -- "$dest")" == "$src" ]]; then
    printf 'already linked: %s\n' "$rel"
    return
  fi

  if [[ -e "$dest" || -L "$dest" ]]; then
    mv -- "$dest" "$dest$BACKUP_SUFFIX"
    printf 'backed up:      %s -> %s\n' "$rel" "$(basename -- "$dest$BACKUP_SUFFIX")"
  fi

  ln -s -- "$src" "$dest"
  printf 'linked:         %s\n' "$rel"
}

for top in "${TOP_LEVEL[@]}"; do
  src="$REPO_DIR/$top"
  [[ -e "$src" ]] || continue

  if [[ -d "$src" ]]; then
    while IFS= read -r -d '' file; do
      link_file "$file"
    done < <(find "$src" -type f -print0)
  else
    link_file "$src"
  fi
done

printf '\nDone. Restart your shell (or run: exec zsh) to pick up shell changes.\n'
