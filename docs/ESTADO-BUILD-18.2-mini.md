# Anymous 18.2-mini "Skoll Night" — estado de build

Edição **mini** da 18.x: desktop Cutefish completo, instalador Anymous e app do
gestor de ficheiros, **sem as ferramentas de hacking** e sem os grandes
bundles que só ocupam espaço. Base **Debian 13.8 trixie + Cutefish**.

> **REGRA DE VERSÃO:** toda alteração exige bump de versão. Versão atual:
> **18.2-mini**. Regras completas em `../REGRAS.md`.
> **Documento da revisão anterior:** `ESTADO-BUILD-18.1-r5.md`.

---

## 1. Identidade da versão

| Item | Valor |
|---|---|
| Nome | Anymous 18.2-mini "Skoll Night" |
| Base | Debian 13.8 (trixie) + Cutefish (Wayland) |
| Kernel | 6.12.121+deb13-amd64 |
| Volume da ISO | `OA_LIVE` |
| Boot | BIOS legado + UEFI (El Torito) |
| Autologin | usuário `live` no `cutefish-dm` |

O codename da linha 18.x passou de "Tahoe" para **"Skoll Night"**.

---

## 2. Alterações da 18.2-mini

### 2.1 Edição mini

Os pacotes são removidos **dentro do LiveRoot** durante o remaster (chroot
sobre o overlay temporário), portanto o sistema real não é alterado. A lista
está em `overlay/usr/local/bin/anymous-mini` e cobre:

- ferramentas de hacking (nmap, hashcat, sqlmap, hydra, aircrack-ng, wifite,
  metasploit, bettercap, binwalk, gdb, …);
- Docker/containerd, QEMU, Java;
- kernels antigos (fica só o 6.12.121);
- firmware de hardware exótico (netronome, marvell, nvidia, mediatek);
- toolchain de compilação (gcc, cmake, clang, libicu-dev);
- documentação GNOME, fontes CJK, OpenCL (libpocl).

Grandes bundles excluídos do squashfs por `custom.exclude.list` (ficam no
sistema real): runtimes Flatpak, Metasploit, zphisher e o firmware AAVMF de
ARM.

Compressão do squashfs: **zstd nível 19**.

### 2.2 Gestor de ficheiros próprio

- `anymous-files` (GTK3, tema MacTahoe-Dark), com ícones por tipo de ficheiro,
  compressão ZIP/TAR.GZ/TAR.XZ, extração, encriptação GPG AES-256,
  desencriptação, propriedades, ordenação e pesquisa.
- Corre sempre como administrador: relança-se por `pkexec` com a política
  `org.anymous.files` (`auth_admin`).

### 2.3 Mantido

- Instalador Anymous (Cutefish Installer com branding Anymous e
  `--bootloader-id=anymous`).
- Helium, Waydroid (sem imagens), MB WhatsApp, app de transferência 1.0.2,
  desktop Cutefish completo, `live-boot`.

---

## 3. ISO final

| Item | Valor |
|---|---|
| Arquivo local | `/home/eggs/Anymous-18.2-mini-amd64.iso` |
| Tamanho | `2.514.124.800` bytes (2,34 GiB) |
| SHA-256 | `ce996786e6183d2fbfc55533f147801c6b8be4b270440057c0d2579c8dbcda19` |

Hash em `../SHA256SUMS.mini`.

---

## 4. Build

```bash
sudo ./scripts/build-iso-eggs.sh
```

A mesma build serve as duas edições; a edição mini vem do passo
`anymous-mini` no plano do penguins-eggs (`base.yaml.tmpl`) e das exclusões em
`custom.exclude.list`/`custom.yaml` do overlay.

---

## 5. Validação

ISO montada em loop e verificada:

- Presentes: `cutefish-compositor`, `cutefish-dm`, `cutefish-installer` +
  serviço + autostart, `anymous-files`, `helium` e
  `opt/anymous-iso-downloader`.
- Ausentes: `opt/metasploit-framework`, `opt/zphisher`,
  `var/lib/flatpak`, `usr/share/AAVMF`, `nmap`, `docker`, `gcc`, `jvm`.
- Um só kernel (`vmlinuz-6.12.121+deb13-amd64`).
- `scripts/live` no initrd; menu GRUB com `set timeout=10` e entradas
  “Iniciar Anymous 18.2” e “RAM mode”.
- `EFI/BOOT` apenas (sem `EFI/debian`).

---

## 6. Observações

- A ISO é copiada para o Ventoy **como arquivo**, nunca com `dd`.
- As partes da ISO ainda não foram publicadas no GitHub; o pendrive do
  Ventoy precisa de ser reconectado.
- O Nautilus foi mantido como gestor padrão enquanto o `anymous-files` é
  estabilizado; o `anymous-files` já está instalado e disponível no menu.
