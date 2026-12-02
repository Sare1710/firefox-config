#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Utilizare:
  ./install.sh "/calea/către/profilul-Firefox"

Calea profilului poate fi găsită în Firefox la about:support,
în secțiunea „Profile Folder / Director profil”.
EOF
}

if [[ $# -ne 1 ]]; then
  usage
  exit 2
fi

profile_dir=${1%/}

if [[ ! -d "$profile_dir" ]]; then
  printf 'Eroare: directorul profilului nu există: %s\n' "$profile_dir" >&2
  exit 1
fi

if [[ ! -f "$profile_dir/prefs.js" ]]; then
  printf 'Eroare: directorul nu pare să fie un profil Firefox (prefs.js lipsește).\n' >&2
  exit 1
fi

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
timestamp=$(date '+%Y%m%d-%H%M%S')
backup_dir="$profile_dir/firefox-config-backup-$timestamp"

mkdir -p "$profile_dir/chrome"

files_to_backup=()
[[ -f "$profile_dir/chrome/userChrome.css" ]] && files_to_backup+=("chrome/userChrome.css")
[[ -f "$profile_dir/user.js" ]] && files_to_backup+=("user.js")

if ((${#files_to_backup[@]})); then
  mkdir -p "$backup_dir/chrome"
  for relative_path in "${files_to_backup[@]}"; do
    cp -- "$profile_dir/$relative_path" "$backup_dir/$relative_path"
  done
  printf 'Backup creat în: %s\n' "$backup_dir"
fi

cp -- "$script_dir/chrome/userChrome.css" "$profile_dir/chrome/userChrome.css"
cp -- "$script_dir/user.js" "$profile_dir/user.js"

cat <<'EOF'
Configurația a fost instalată.

Preferința necesară este inclusă automat:
  toolkit.legacyUserProfileCustomizations.stylesheets = true

Pornește sau repornește complet Firefox.
EOF
