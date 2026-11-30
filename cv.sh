#!/bin/bash
set -euo pipefail

usage() {
  echo "Usage: ./cv.sh <command>"
  echo ""
  echo "Commands:"
  echo "  lint    Run all linters (markdownlint, yamllint, shellcheck, lychee)"
  echo "  build   Build the PDF from markdown"
  echo "  all     Run lint then build"
}

lint() {
  local failed=0

  echo "==> markdownlint"
  markdownlint-cli2 "**/*.md" || failed=1

  echo "==> yamllint"
  yamllint --strict .github/workflows/ || failed=1

  echo "==> shellcheck"
  shellcheck cv.sh || failed=1

  echo "==> lychee"
  lychee simon-forster-cv.md || failed=1

  if [ "$failed" -ne 0 ]; then
    echo ""
    echo "Lint failed."
    exit 1
  fi

  echo ""
  echo "All lint checks passed."
}

build() {
  echo "==> pandoc"
  pandoc simon-forster-cv.md -o simon-forster-cv.pdf -V geometry:margin=2cm -V pagestyle=empty
  echo "Built simon-forster-cv.pdf"
}

case "${1:-}" in
  lint)  lint ;;
  build) build ;;
  all)   lint && build ;;
  *)     usage; exit 1 ;;
esac
