# Anymous 18.1-r5 "Skoll Night" — estado de build

Revisão da 18.1 que inclui o instalador Anymous na ISO live, a app de
transferência 1.0.2 e a correção do marcador de confiança do lançador.
Base **Debian 13.8 trixie + Cutefish**, ISO híbrida BIOS/UEFI para Ventoy.

> **REGRA DE VERSÃO:** toda alteração exige bump de versão. Versão atual:
> **18.1-r5**. Regras completas em `../REGRAS.md`.
> **Documento da revisão anterior:** `ESTADO-BUILD-18.1-r4.md`.

---

## 1. Identidade da versão

| Item | Valor |
|---|---|
| Nome | Anymous 18.1-r5 "Skoll Night" |
| Base | Debian 13.8 (trixie) + Cutefish (Wayland) |
| Kernel | 6.12.121+deb13-amd64 |
| Volume da ISO | `OA_LIVE` |
| Boot | BIOS legado + UEFI (El Torito) |
| Autologin | usuário `live` no `cutefish-dm` |

---

## 2. Alterações da r5

### 2.1 Instalador Anymous no live

- Recompilado a partir do upstream `cutefishos/cutefish-installer` com
  branding Anymous: textos da interface, `.desktop`, traduções, ícone,
  tema GRUB (`/usr/share/grub/themes/anymous/theme.txt`), label da
  partição raiz (`Anymous`) e vendor do polkit.
- `grub-install` usa `--bootloader-id=anymous`; nunca `EFI/debian`.
- O pacote (`cutefish-installer_1.0~anymous18.1r5-1_amd64.deb`) fica no
  live e é removido do sistema destino pelo próprio instalador
  (`plan::livePackages()`), evitando que sobreviva à instalação.
- Autostart via `/etc/xdg/autostart/cutefish-installer.desktop`
  (`OnlyShowIn=Cutefish;`).

### 2.2 App de transferência 1.0.2

- `Anymous ISO Downloader` 1.0.2 (`opt/anymous-iso-downloader`).
- Transferência com 32 chunks por parte (64 ligações), timeouts mais
  curtos, retry com backoff máximo de 8 s e sem contar tentativas quando
  houve progresso.
- Artefactos publicados: `.deb`, `Setup.exe` e `.zip` (release `v18.1-r4`).

### 2.3 trust-desktop.sh

- Removido o `exit 0` prematuro que impedia a marcação de confiança do
  lançador no ambiente de trabalho.
- Cópia do script mantida em `overlay/etc/penguins-eggs.d/scripts/`.

---

## 3. ISO final

| Item | Valor |
|---|---|
| Arquivo local | `/home/eggs/Anymous-18.1-r5-amd64.iso` |
| Tamanho | `4.747.051.008` bytes (4,42 GiB) |
| SHA-256 | `2ff66e57c6363afb9f6944a0d4200752b04b0a46224530fc613ab526a2045ced` |
| Partes | `part-00` (1.992.294.400), `part-01` (1.992.294.400) e `part-02` (762.462.208) |

Hashes das partes em `../SHA256SUMS.parts`; hash da ISO em `../SHA256SUMS.iso`.

---

## 4. Build

```bash
sudo ./scripts/build-iso-eggs.sh
```

O script atualiza o initramfs, remove `/etc/anymous-firstboot-done` e restos
de builds antigas, roda `eggs remaster --anonymous --path /home/eggs`,
renomeia a imagem para `Anymous-18.1-r5-amd64.iso` e grava `SHA256SUMS`.

---

## 5. Validação

ISO montada em loop e verificada:

- Instalador Anymous presente no squashfs: `/usr/bin/cutefish-installer`,
  `/usr/libexec/cutefish-installer-service`, autostart
  `/etc/xdg/autostart/cutefish-installer.desktop`, `.desktop` em
  `/usr/share/applications`, ícone `anymous-installer`, tema
  `/usr/share/grub/themes/anymous/theme.txt` e policy polkit.
- Strings do binário: “Welcome to Anymous”, “Install Anymous”, “Anymous Is
  Installed”; serviço com `--bootloader-id=anymous` e tema `anymous`.
- `cutefish-installer` e `anymous-iso-downloader` registados no
  `var/lib/dpkg/status` do live (o instalador remove o primeiro no destino).
- App no live: `/opt/anymous-iso-downloader` versão **1.0.2**,
  `CHUNKS_PER_PART = 32`.
- `/usr/local/bin/trust-desktop` sem o `exit 0` prematuro.
- `scripts/live` presente no initrd; menu GRUB com `set timeout=10`.
- `EFI/BOOT` sem diretório `debian`; `efi.img` contém apenas `EFI/BOOT`.
- Sem `/var/lib/waydroid/images` na ISO.

---

## 6. Observações

- A ISO é copiada para o Ventoy **como arquivo**, nunca com `dd`.
- As imagens do Waydroid continuam fora da ISO; `sudo waydroid init`
  baixa-as quando necessário.
- O binário do compositor continua modificado de propósito; não
  reinstalar o pacote stock do Cutefish.
