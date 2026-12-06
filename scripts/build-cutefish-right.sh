#!/usr/bin/env bash
# Compila a biblioteca que move os botões dos apps Cutefish para a direita.
#
# É necessário ter o fonte do cutefish-toolkit no commit 111537f (o mesmo do
# toolkit instalado), pois os cabeçalhos definem o layout da classe.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLKIT="${1:-/tmp/opencode/cutefish-src/cutefish-toolkit}"
OUT="$REPO_DIR/overlay/usr/local/lib/anymous/libcutefish-right.so"

if [[ ! -f "$TOOLKIT/src/ui/window_header.h" ]]; then
    echo "ERRO: fonte do toolkit não encontrado em $TOOLKIT" >&2
    echo "Uso: $0 /caminho/para/cutefish-toolkit" >&2
    exit 1
fi

mkdir -p "$(dirname "$OUT")"
g++ -std=c++20 -O2 -fPIC -shared -I "$TOOLKIT/src" \
    -o "$OUT" "$REPO_DIR/src/cutefish-right.cpp" -ldl

echo "Testando símbolos..."
nm -D --defined-only "$OUT" | grep -q WindowHeader6layoutEv || {
    echo "ERRO: símbolo WindowHeader::layout não exportado" >&2
    exit 1
}
if ldd -r "$OUT" 2>&1 | grep -i 'undefined\|not found'; then
    echo "ERRO: a biblioteca tem símbolos pendentes" >&2
    exit 1
fi

echo "OK: $OUT"
echo "Para instalar: sudo install -m644 '$OUT' /usr/local/lib/anymous/libcutefish-right.so"
