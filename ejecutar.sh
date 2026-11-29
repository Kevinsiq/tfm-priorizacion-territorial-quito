#!/usr/bin/env bash
# Ejecuta los notebooks indicados, en orden, y guarda sus resultados dentro de cada archivo.
# Uso:  ./ejecutar.sh 00 01 02
set -euo pipefail
cd "$(dirname "$0")"
# activa el entorno del proyecto si existe y no esta activo
if [ -z "${VIRTUAL_ENV:-}" ] && [ -f .venv/bin/activate ]; then source .venv/bin/activate; fi
for n in "$@"; do
  nb=$(ls notebooks/${n}_*.ipynb)
  echo ">>> Ejecutando $nb"
  inicio=$(date +%s)
  jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=-1 "$nb"
  echo "    terminado en $(( ($(date +%s) - inicio) / 60 )) min"
done
echo "Listo."
