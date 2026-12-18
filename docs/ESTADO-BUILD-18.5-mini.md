# Anymous 18.5-mini "Skoll Night" — estado de build

Edição **mini** final da linha 18.x: desktop Cutefish completo, instalador
Anymous, o gestor de ficheiros **Encrypt** e as apps escolhidas, sem a maioria
das ferramentas de hacking nem os grandes bundles. Base **Debian 13.8 trixie +
Cutefish**.

> **REGRA DE VERSÃO:** toda alteração exige bump de versão. Versão atual:
> **18.5-mini**. Regras completas em `../REGRAS.md`.
> **Documento da revisão anterior:** `ESTADO-BUILD-18.1-r5.md`.

---

## 1. Identidade da versão

| Item | Valor |
|---|---|
| Nome | Anymous 18.5-mini "Skoll Night" |
| Base | Debian 13.8 (trixie) + Cutefish (Wayland) |
| Kernel | 6.12.121+deb13-amd64 |
| Volume da ISO | `OA_LIVE` |
| Boot | BIOS legado + UEFI (El Torito) |
| Autologin | usuário `live` no `cutefish-dm` |

O codename da linha 18.x passou de "Tahoe" para **"Skoll Night"**.

---

## 2. Alterações da edição mini

### 2.1 Remoção de pacotes

Os pacotes são removidos **dentro do LiveRoot** durante o remaster (chroot
sobre o overlay temporário), portanto o sistema real não é alterado. A lista
está em `overlay/usr/local/bin/anymous-mini`:

- maioria das ferramentas de hacking (hashcat, bettercap, sqlmap, hydra,
  aircrack-ng, metasploit, binwalk, gdb, …);
- Docker/containerd, QEMU e libvirt, Java;
- kernels antigos (fica só o 6.12.121);
- firmware de hardware exótico (netronome, marvell, nvidia, mediatek);
- toolchain de compilação (gcc, cmake, clang, libicu-dev);
- documentação GNOME, fontes CJK, OpenCL (libpocl).

Grandes bundles excluídos do squashfs por `custom.exclude.list` (ficam no
sistema real): runtimes Flatpak, Metasploit e o firmware AAVMF de ARM.

Compressão do squashfs: **zstd nível 19**.

### 2.2 Apps mantidas (pedido do usuário)

tor, Helium, Wireshark/tshark, Neovim, Monero GUI, nmap, net-tools, zphisher,
wifite, FDR SYSTEM, Encrypt e o instalador Anymous.

### 2.3 Gestor de ficheiros Encrypt

- `encrypt-ui` 2.0.1 (GTK3, tema MacTahoe-Dark), com lista agrupada por tipo,
  compressão ZIP/TAR, encriptação GPG simétrica e assimétrica, assinatura,
  verificação e gestão de chaves.
- `Nautilus v2` (Nautilus 48.3 recompilado com ações de encriptação) também
  presente.

### 2.4 Serviços

Mascarados no LiveRoot os serviços que falhavam no boot:
`waydroid-container`, `fwupd-refresh`, `speech-dispatcher`, `libvirtd`,
`gnome-remote-desktop` e `systemd-networkd-wait-online`.

### 2.5 Shell

`/etc/skel` com o oh-my-bash e o `.bashrc` do tema `tutorial`, aplicado aos
novos utilizadores (live e instalação).

---

## 3. ISO final

| Item | Valor |
|---|---|
| Arquivo local | `/home/eggs/Anymous-18.5-mini-amd64.iso` |
| Tamanho | `2.475.753.472` bytes (2,31 GiB) |
| SHA-256 | `eb6ae5da0ff492efcf860b079066be891d569b67d56679954ae20d8101bf7333` |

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

- Presentes: `tor`, `helium`, `wireshark`, `tshark`, `nmap`, `nvim`,
  `wifite`, `zphisher`, `encrypt-ui`, `encrypt` (Nautilus v2),
  `monero-wallet-gui`, `cutefish-installer` + serviço, `cutefish-compositor`,
  `cutefish-dm`.
- Um só kernel (`vmlinuz-6.12.121+deb13-amd64`).
- `scripts/live` no initrd; menu GRUB com `set timeout=10`.
- `EFI/BOOT` apenas (sem `EFI/debian`).
- 10 unidades mascaradas em `/etc/systemd/system`.

Boot testado em QEMU na 18.3 (mesma base): chega ao login; os únicos serviços
a falhar (`waydroid-container`, `fwupd-refresh`, `speech-dispatcher`) foram
mascarados nesta versão.

---

## 6. Observações

- A ISO é copiada para o Ventoy **como arquivo**, nunca com `dd`.
- As partes da ISO ainda não foram publicadas no GitHub; o pendrive do
  Ventoy precisa de ser reconectado.
- GNS3 não entra: está instalado em `~/bin` e `/home/aycher` é excluído da ISO.
