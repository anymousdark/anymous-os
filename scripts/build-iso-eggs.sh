#!/usr/bin/env bash
# Anymous 18.1 — gera a ISO com o penguins-eggs.
# Uso: sudo ./scripts/build-iso-eggs.sh [--ventoy /caminho/do/ventoy]
# Requer: penguins-eggs, xorriso, mksquashfs, live-boot.
set -euo pipefail

VERSION="18.6-mini"
BASE="/home/eggs"
FINAL="$BASE/Anymous-${VERSION}-amd64.iso"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENTOY_DIR=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --ventoy)
            VENTOY_DIR="${2:?informe o diretório do Ventoy}"
            shift 2
            ;;
        *)
            echo "Uso: $0 [--ventoy /caminho/do/ventoy]" >&2
            exit 1
            ;;
    esac
done

say() { printf '\n== %s ==\n' "$*"; }
die() { printf 'ERRO: %s\n' "$*" >&2; exit 1; }

[[ $EUID -eq 0 ]] || die "rode com sudo."
. /etc/os-release
[[ "${ID:-}" == "anymous" ]] || die "este script deve rodar no Anymous (ID=anymous)."

for cmd in eggs xorriso mksquashfs lsinitramfs; do
    command -v "$cmd" >/dev/null || die "$cmd não encontrado."
done

# Sem o live-boot no initramfs o ISO não encontra o sistema live e reinicia
# em loop. Foi a causa do problema corrigido na 18.1.
if ! dpkg -s live-boot >/dev/null 2>&1; then
    say "instalando live-boot/live-config/live-tools"
    apt-get update
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
        live-boot live-boot-initramfs-tools live-config live-tools
fi

say "atualizando o initramfs"
update-initramfs -u -k all
# Sem -q: com pipefail, o grep -q fecha o pipe cedo e o lsinitramfs recebe
# SIGPIPE, fazendo a verificação falhar mesmo com o scripts/live presente.
lsinitramfs "/boot/initrd.img-$(uname -r)" | grep -x "scripts/live" >/dev/null \
    || die "o initramfs não contém scripts/live (live-boot ausente)."

say "limpando estado de primeiro boot e restos de builds antigas"
FIRSTBOOT_DONE=/etc/anymous-firstboot-done
rm -f "$FIRSTBOOT_DONE"
trap 'touch "$FIRSTBOOT_DONE"' EXIT
rm -rf "$BASE/isodir" "$BASE/liveroot" "$BASE/.overlay"
mkdir -p "$BASE"

say "gerando a ISO com penguins-eggs"
eggs remaster --anonymous --path "$BASE"

NEW=$(find "$BASE" -maxdepth 1 -name 'egg-of-*.iso' -printf '%T@ %p\n' \
    | sort -nr | head -1 | cut -d' ' -f2-)
[[ -n "$NEW" && -f "$NEW" ]] || die "o eggs não gerou nenhum ISO."

mv -f "$NEW" "$FINAL"
sync

SIZE=$(stat -c %s "$FINAL")
SHA=$(sha256sum "$FINAL" | cut -d' ' -f1)
printf '%s  %s\n' "$SHA" "$(basename "$FINAL")" > "$REPO_DIR/SHA256SUMS"

say "ISO pronta"
printf 'Arquivo: %s\nTamanho: %s bytes\nSHA-256: %s\n' "$FINAL" "$SIZE" "$SHA"

if [[ -n "$VENTOY_DIR" ]]; then
    [[ -d "$VENTOY_DIR" ]] || die "Ventoy não encontrado: $VENTOY_DIR"
    say "copiando para o Ventoy como arquivo (nunca dd)"
    cp -f "$FINAL" "$VENTOY_DIR/"
    cp -f "$REPO_DIR/SHA256SUMS" "$VENTOY_DIR/SHA256SUMS"
    sync
    ( cd "$VENTOY_DIR" && sha256sum -c SHA256SUMS )
fi
