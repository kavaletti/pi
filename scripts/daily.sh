#!/scripts/bash

DIR="{$1:-}"

echo "$(date --iso-8601=seconds)"
echo "$USER"

if [ -d "$DIR" ]; then
  (find "$DIR" -maxdepth 1 -type f | wc -l)&&
  (find "$DIR" -maxdepth 1 -type d | wc -l)
else
  echo "Katalog nie istnieje"
  exit 1
fi 
