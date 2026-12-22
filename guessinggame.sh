#!/usr/bin/env bash

count_files() {
  local item
  local total=0

  for item in * .*; do
    if [[ -f $item ]]; then
      total=$((total + 1))
    fi
  done

  printf '%s\n' "$total"
}

answer=$(count_files)
echo "Devinez le nombre de fichiers dans le répertoire actuel."

while true; do
  read -r -p "Votre estimation : " guess || {
    echo "Aucune entrée reçue." >&2
    exit 1
  }

  if [[ ! $guess =~ ^[0-9]+$ ]]; then
    echo "Veuillez entrer un nombre entier."
  elif ((10#$guess < answer)); then
    echo "Trop bas ! Essayez encore."
  elif ((10#$guess > answer)); then
    echo "Trop haut ! Essayez encore."
  else
    echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers : $answer"
    break
  fi
done
