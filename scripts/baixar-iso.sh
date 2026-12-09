#!/usr/bin/env bash
# Baixa as partes da ISO 18.1 do GitHub, verifica os hashes, junta e confere
# o SHA256 do arquivo final.
# Uso: bash baixar-iso.sh [diretório-de-destino]
set -euo pipefail

VERSION="18.1-r4"
REPO="anymousdark/anymous-os"
FULL_SHA="fd0a42a0b2c1cdea9e7dec876626bbab8259517b77e8cbdab05f5563d005b3b7"
PARTS=(
    "Anymous-18.1-r4-amd64.iso.part-00"
    "Anymous-18.1-r4-amd64.iso.part-01"
)
ISO="Anymous-${VERSION}-amd64.iso"
DEST="${1:-$PWD/anymous-${VERSION}}"
BASE="https://github.com/${REPO}/releases/download/v${VERSION}"

say() { printf '\n== %s ==\n' "$*"; }
die() { printf 'ERRO: %s\n' "$*" >&2; exit 1; }

command -v curl >/dev/null || die "curl não encontrado."
command -v sha256sum >/dev/null || command -v shasum >/dev/null || die "sha256sum/shasum não encontrado."

mkdir -p "$DEST"
cd "$DEST"

say "baixando partes da release v$VERSION"
for f in "${PARTS[@]}" "SHA256SUMS.parts"; do
    say "$f"
    curl -fL --retry 3 --retry-delay 2 -o "$f" "$BASE/$f"
done

say "verificando hashes das partes"
if command -v sha256sum >/dev/null; then
    sha256sum -c SHA256SUMS.parts
else
    shasum -a 256 -c SHA256SUMS.parts
fi

say "juntando as partes"
cat "${PARTS[@]}" > "$ISO"

say "verificando SHA256 da ISO completa"
if command -v sha256sum >/dev/null; then
    printf '%s  %s\n' "$FULL_SHA" "$ISO" | sha256sum -c -
else
    actual="$(shasum -a 256 "$ISO" | awk '{print $1}')"
    [[ "$actual" == "$FULL_SHA" ]] || die "hash da ISO não confere: $actual"
    printf '%s  %s\n' "$actual" "$ISO"
fi

say "pronto: $DEST/$ISO"
printf 'Copie a ISO como arquivo para o Ventoy. Nunca use dd.\n'
