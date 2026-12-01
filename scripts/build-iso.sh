#!/usr/bin/env bash
# Anymous — gera filesystem.squashfs e ISO híbrida BIOS/UEFI.
# Uso: sudo ./scripts/build-iso.sh [versão] [--ventoy /caminho/do/ventoy]
# Requer: squashfs-tools, xorriso, rootfs preparado e ~/isobuild.
set -euo pipefail

VERSION="${1:-12.8}"
if [[ "$VERSION" == --* ]]; then
    VERSION="12.8"
else
    shift || true
fi

VENTOY_DIR=""
if [[ "${1:-}" == "--ventoy" ]]; then
    VENTOY_DIR="${2:?informe o diretório do Ventoy}"
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
USER_NAME="${SUDO_USER:-$USER}"
USER_HOME="$(getent passwd "$USER_NAME" | cut -d: -f6)"
USER_HOME="${USER_HOME:-$HOME}"
ROOTFS="${ROOTFS:-$USER_HOME/anymous-root}"
ISOBUILD="${ISOBUILD:-$USER_HOME/isobuild}"
OUTDIR="${OUTDIR:-$REPO_DIR}"
ISOHDPFX="${ISOHDPFX:-$USER_HOME/isohdpfx.bin}"
ISO="$OUTDIR/Anymous-${VERSION}-amd64.iso"
SQUASHFS="$ISOBUILD/live/filesystem.squashfs"

say() { printf '\n== %s ==\n' "$*"; }
die() { printf 'ERRO: %s\n' "$*" >&2; exit 1; }

[[ $EUID -eq 0 ]] || die "rode com sudo (mksquashfs precisa de root para preservar donos)."
[[ -d "$ROOTFS" ]] || die "rootfs não encontrado: $ROOTFS"
[[ -d "$ISOBUILD" ]] || die "árvore da ISO não encontrada: $ISOBUILD"
[[ -f "$ISOHDPFX" ]] || die "MBR híbrido não encontrado: $ISOHDPFX"
command -v mksquashfs >/dev/null || die "mksquashfs não instalado (squashfs-tools)."
command -v xorriso >/dev/null || die "xorriso não instalado."

# Nunca incluir /proc, /sys, /dev ou /run de um chroot no squashfs.
if findmnt -rn -o TARGET 2>/dev/null | awk -v b="$ROOTFS" 'index($0,b"/")==1' | grep -q .; then
    die "há montagens dentro de $ROOTFS; desmonte proc/sys/dev/run antes do build"
fi

say "versão $VERSION"
say "limpando cache do APT no rootfs"
rm -rf "$ROOTFS/var/cache/apt/archives"/*.deb \
       "$ROOTFS/var/cache/apt/archives"/partial/* \
       "$ROOTFS/var/lib/apt/lists"/* \
       "$ROOTFS/tmp"/* "$ROOTFS/var/tmp"/* 2>/dev/null || true
mkdir -p "$ROOTFS/var/cache/apt/archives/partial" "$ROOTFS/var/lib/apt/lists/partial"

say "gerando squashfs (1 processador)"
mkdir -p "$ISOBUILD/live"
rm -f "$SQUASHFS"
mksquashfs "$ROOTFS" "$SQUASHFS" \
    -comp zstd -Xcompression-level 3 -b 1048576 \
    -no-tailends -noappend -processors 1

say "gerando ISO"
mkdir -p "$OUTDIR"
rm -f "$ISO"
xorriso -as mkisofs -r -J -l -iso-level 3 -full-iso9660-filenames -V OA_LIVE \
    -isohybrid-mbr "$ISOHDPFX" \
    -b isolinux/isolinux.bin -c isolinux/boot.cat \
    -no-emul-boot -boot-load-size 4 -boot-info-table \
    -eltorito-alt-boot -e EFI/BOOT/efi.img -no-emul-boot \
    -boot-load-size 24576 -isohybrid-gpt-basdat \
    -o "$ISO" "$ISOBUILD"

say "SHA256"
( cd "$OUTDIR" && sha256sum "$(basename "$ISO")" | tee SHA256SUMS )

if [[ -n "$VENTOY_DIR" ]]; then
    [[ -d "$VENTOY_DIR" ]] || die "Ventoy não encontrado: $VENTOY_DIR"
    say "copiando para o Ventoy como arquivo (nunca dd)"
    cp -f "$ISO" "$VENTOY_DIR/"
    cp -f "$OUTDIR/SHA256SUMS" "$VENTOY_DIR/SHA256SUMS"
    sync
    sha256sum "$VENTOY_DIR/$(basename "$ISO")"
fi

say "pronto: $ISO"
