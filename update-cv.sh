#!/usr/bin/env bash
# Update the CV on the website from the Overleaf resume project.
#   1. pulls the latest resume from Overleaf into resume/
#   2. builds the PDF with LaTeX
#   3. copies it to assets/files/cv.pdf, which the site's CV links point to
# Usage: ./update-cv.sh
set -euo pipefail
cd "$(dirname "$0")"

git -C resume pull --ff-only

# The main file is main.tex if there is one, otherwise the first .tex file with \documentclass
if [ -f resume/main.tex ]; then
  main=resume/main.tex
else
  main=$(grep -l '\\documentclass' resume/*.tex | head -n 1)
fi

# Use XeLaTeX when the resume loads its own fonts, pdfLaTeX otherwise
engine=-pdf
if grep -qE 'fontspec|xeCJK|\\setmainfont' "$main"; then engine=-xelatex; fi

mkdir -p .cv-build
latexmk "$engine" -interaction=nonstopmode -halt-on-error -outdir="$PWD/.cv-build" -cd "$main"

mkdir -p assets/files
cp ".cv-build/$(basename "${main%.tex}").pdf" assets/files/cv.pdf
echo "Updated assets/files/cv.pdf"
