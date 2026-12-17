#!/usr/bin/env bash
# Assemble le site à partir des énoncés déjà générés dans FSE_Test2.
# Usage : site/assembler.sh <dossier FSE_Test2> <dossier de sortie>
set -euo pipefail
source=$1
sortie=$2
ici=$(cd "$(dirname "$0")" && pwd)

mkdir -p "$sortie"
cp "$ici/index.html" "$sortie/"
touch "$sortie/.nojekyll"

# Énoncés et fichiers de départ seulement : les sources Quarto ne sont pas publiées.
for tp in "$source"/TP*/; do
  nom=$(basename "$tp")
  mkdir -p "$sortie/$nom"
  cp -r "$tp/enonce" "$tp/fichiers-etudiants" "$sortie/$nom/"
  # Dans le menu, « TPx » devient un lien vers l'accueil du site.
  sed -i "s|<strong>$nom</strong>|<strong><a href=\"../../index.html\">Accueil</a> · $nom</strong>|" "$sortie/$nom"/enonce/*.html
done

# Les adresses de l'ancien site mènent aux nouvelles pages.
rediriger() {
  mkdir -p "$(dirname "$sortie/$1")"
  echo "<!DOCTYPE html><meta charset=\"utf-8\"><title>Page déplacée</title><meta http-equiv=\"refresh\" content=\"0; url=$2\"><a href=\"$2\">Page déplacée</a>" > "$sortie/$1"
}
rediriger tp0/index.html ../TP0/enonce/index.html
for page in index seance-1 seance-2 seance-3 seance-4; do
  rediriger "tp1/$page.html" "../TP1/enonce/$page.html"
done
