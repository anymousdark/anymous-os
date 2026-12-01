#!/usr/bin/env bash
# Remove a barra superior do Cutefish fazendo MenuBarWindow::updateGeometry()
# retornar imediatamente (primeiro byte 0xC3 = ret).
# Uso: sudo ./scripts/patch-compositor.sh /usr/bin/cutefish-compositor
set -euo pipefail

BIN="${1:?uso: $0 /caminho/para/cutefish-compositor}"
[[ -f "$BIN" ]] || { echo "ERRO: não existe: $BIN" >&2; exit 1; }
command -v nm >/dev/null || { echo "ERRO: binutils (nm) não instalado" >&2; exit 1; }

ADDR="$(nm -C "$BIN" 2>/dev/null | awk '/MenuBarWindow::updateGeometry\(\)$/ {print $1; exit}')" || true
[[ -n "$ADDR" ]] || { echo "ERRO: símbolo MenuBarWindow::updateGeometry() não encontrado" >&2; exit 1; }

OFFSET=$((16#$ADDR))
ORIG="$(xxd -p -l 1 -s "$OFFSET" "$BIN")"
if [[ "$ORIG" == "c3" ]]; then
    echo "já patchado: $BIN (offset $ADDR)"
    exit 0
fi

STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="${BIN}.pre-topbar-${STAMP}.bak"
cp -a "$BIN" "$BACKUP"

printf '\xC3' | dd of="$BIN" bs=1 seek="$OFFSET" conv=notrunc status=none

NEW="$(xxd -p -l 1 -s "$OFFSET" "$BIN")"
[[ "$NEW" == "c3" ]] || { echo "ERRO: patch não aplicado" >&2; exit 1; }

echo "patch aplicado: $BIN"
echo "  símbolo: $ADDR"
echo "  backup:  $BACKUP"
echo "  sha256:  $(sha256sum "$BIN" | awk '{print $1}')"
