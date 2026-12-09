#!/usr/bin/env bash
# Divide a ISO 18.1 em 3 partes (cada uma abaixo do limite de 2 GB do GitHub
# Releases) e grava os hashes na raiz do repositório.
set -euo pipefail

VERSION="18.1-r4"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ISO="${1:-/home/eggs/Anymous-${VERSION}-amd64.iso}"
OUT="${2:-$REPO_DIR/release-${VERSION}}"
NAME=$(basename "$ISO")

[[ -f "$ISO" ]] || { echo "ERRO: ISO não encontrada: $ISO" >&2; exit 1; }

rm -rf "$OUT"
mkdir -p "$OUT"

# 1900 MiB por parte: a ISO de 4,24 GiB cabe em 3 partes, todas abaixo do
# limite de 2 GiB por asset do GitHub Releases.
split -b 1900M -d -a 2 --numeric-suffixes=0 "$ISO" "$OUT/$NAME.part-"

cd "$OUT"
sha256sum "$NAME".part-* > "$REPO_DIR/SHA256SUMS.parts"
sha256sum "$ISO" | sed "s|  .*|  $NAME|" > "$REPO_DIR/SHA256SUMS"

echo "== partes geradas =="
ls -lh "$OUT"
echo
echo "== conferindo partes =="
sha256sum -c "$REPO_DIR/SHA256SUMS.parts"
echo
echo "== conferindo a junção =="
EXPECT=$(cut -d' ' -f1 "$REPO_DIR/SHA256SUMS")
JOINED=$(cat "$NAME".part-* | sha256sum | cut -d' ' -f1)
[[ "$JOINED" == "$EXPECT" ]] || { echo "ERRO: a junção não bate com o hash" >&2; exit 1; }
printf '%s  (junção das partes)\n' "$JOINED"
echo
echo "Junte com: cat $NAME.part-* > $NAME"
