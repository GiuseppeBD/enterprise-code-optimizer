#!/usr/bin/env bash
# Installa/aggiorna il collegamento delle skill in questo repo dentro ~/.claude/skills
# su Mac/Linux, tramite symlink.
#
# Uso: dalla cartella del repo esegui:
#   ./install.sh

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills_dir="$HOME/.claude/skills"

mkdir -p "$skills_dir"

for skill_path in "$repo_root"/*/; do
    skill_name="$(basename "$skill_path")"
    link_path="$skills_dir/$skill_name"

    if [ -e "$link_path" ] && [ ! -L "$link_path" ]; then
        echo "Salto '$skill_name': '$link_path' esiste gia' e non e' un symlink. Rimuovila manualmente se vuoi sostituirla."
        continue
    fi

    ln -sfn "${skill_path%/}" "$link_path"
    echo "Collegata: $link_path -> ${skill_path%/}"
done
