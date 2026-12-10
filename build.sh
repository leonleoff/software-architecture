#!/bin/sh
# Compiles every LaTeX document in exercise-*/ and in a sheet's deliverable
# folder exercise-*/requirements/ (each .tex containing \documentclass) into
# <its folder>/build/ and copies the resulting PDFs to dist/<path>-<name>.pdf.
# Deliverable folders also get each PDF next to its source, ready to zip.
# Used by CI; also runs in the dev container:
#   sh build.sh
set -eu
cd "$(dirname "$0")"

rm -rf dist
mkdir -p dist

count=0
for tex in exercise-*/*.tex exercise-*/requirements/*.tex exercise-*/requirements/*/*.tex; do
  [ -f "$tex" ] || continue
  grep -q '\\documentclass' "$tex" || continue
  dir=$(dirname "$tex")
  name=$(basename "$tex" .tex)
  echo "==> $tex"
  latexmk -cd -pdf -interaction=nonstopmode -halt-on-error -file-line-error \
    -outdir=build "$tex"
  cp "$dir/build/$name.pdf" "dist/$(echo "$dir" | tr / -)-$name.pdf"
  case "$dir" in
    */requirements*) cp "$dir/build/$name.pdf" "$dir/$name.pdf" ;;
  esac
  count=$((count + 1))
done

echo "Built $count PDF(s) into dist/"
