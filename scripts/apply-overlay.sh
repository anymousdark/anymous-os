#!/usr/bin/env bash
# Aplica a camada de customização do Anymous em um sistema já instalado.
# Faz backup dos arquivos substituídos antes de copiar.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

die() { printf 'ERRO: %s\n' "$*" >&2; exit 1; }

[[ $EUID -eq 0 ]] || die "execute com sudo: sudo ./scripts/apply-overlay.sh"
. /etc/os-release
[[ "${ID:-}" == "anymous" ]] || die "este overlay é para o Anymous (ID=anymous). Não aplique o /etc/ld.so.preload em outra distro."

STAMP=$(date +%Y%m%d-%H%M%S)
BACKUP="/root/anymous-overlay-$STAMP.tar.gz"
FILES=$(cd "$REPO_DIR/overlay" && find . -type f -printf '%P\n')

echo "Backup dos arquivos atuais em $BACKUP"
tar czf "$BACKUP" -C / --ignore-failed-read $FILES

echo "Copiando overlay para /..."
cp -a "$REPO_DIR/overlay/." /

chmod 0755 /usr/local/bin/anymous-postinstall \
           /usr/local/bin/anymous-session-fix \
           /usr/local/bin/anymous-waydroid \
           /usr/local/sbin/anymous-cleanup \
           /usr/local/sbin/anymous-fix-ui
chmod 0644 /usr/local/lib/anymous/libcutefish-right.so /etc/ld.so.preload

systemctl daemon-reload
systemctl enable anymous-cleanup.service anymous-firstboot.service 2>/dev/null || true

echo "Reaplicando o layout nas contas existentes..."
for h in /home/* /etc/skel; do
    [[ -d "$h" ]] || continue
    /usr/local/sbin/anymous-fix-ui "$h" || true
done

command -v update-grub >/dev/null && update-grub || true
command -v update-initramfs >/dev/null && update-initramfs -u -k all || true

echo
echo "Concluído. Reinicie para aplicar tudo."
