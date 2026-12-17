# Anymous 18.1 "Tahoe"

**Uma distro Linux leve, privada e pronta para testes de segurança — baseada em Debian 13 (trixie) e Cutefish.**

Anymous é uma ISO híbrida BIOS/UEFI feita para rodar direto do pendrive (Ventoy) ou ser instalada em disco. O foco é ter um desktop simples e rápido, com privacidade por padrão e um conjunto de ferramentas ofensivas/forenses já disponível, sem transformar o sistema em um labirinto de configs.

**Repositório oficial:** <https://github.com/anymousdark/anymous-os>  
**Release 18.1-r5:** <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r5>

[![Baixar ISO](https://img.shields.io/badge/Baixar%20ISO-18.1--r5-2ea44f?style=for-the-badge&logo=github)](https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r5)

> **Versão atual:** 18.1-r5 "Tahoe"
> **Base:** Debian 13.8 trixie + Cutefish (Wayland)
> **Volume da ISO:** `OA_LIVE`
> **Boot:** BIOS legado + UEFI

---

## Destaques da 18.1-r5

- **Instalador Anymous no live**: o Cutefish Installer foi recompilado com branding Anymous (textos, ícone, tema GRUB e label da partição) e usa `--bootloader-id=anymous`; o pacote é removido pelo próprio instalador no sistema destino.
- **App de transferência 1.0.2**: o Anymous ISO Downloader incluído no live transfere com 32 chunks por parte, timeouts curtos e retry com backoff máximo de 8 s.
- **`trust-desktop.sh` corrigido**: o `exit 0` prematuro impedia o marcador de confiança do lançador no ambiente de trabalho.
- **Botões de janela à direita** (`:minimize,maximize,close`) no Qt, no GTK 3/4 e nos aplicativos do Cutefish.
- **Correção dos apps Cutefish** por `LD_PRELOAD`: uma biblioteca pequena substitui apenas `WindowHeader::layout()`, sem recompilar o toolkit nem o Skia.
- **Barra superior removida** do compositor: as janelas usam a tela inteira, sem faixa reservada.
- **Dock sempre visível**, com os botões de janela à direita.
- **Chromium removido** da imagem; **Helium 0.22.7.1** é o navegador padrão.
- **Waydroid sob demanda**: Android em container, com o serviço desabilitado no boot.
- **Waydroid após reiniciar**: o módulo `loop` é carregado no boot por
  `/etc/modules-load.d/waydroid.conf`; sem isso o container falhava em
  “failed to setup loop device” ao montar `system.img`.
- **MB WhatsApp 3.4.3** (`com.whatsamb`) instalado no sistema, via `libndk`,
  para uso como dispositivo complementar.
- **ISO reconstruída com `live-boot`**: a build anterior reiniciava no boot porque o initramfs não encontrava o sistema live.
- **Boot de fallback corrigido**: o `anymous-cleanup` agora cria
  `EFI/anymous/grub.cfg` e `EFI/BOOT/grub.cfg` com o UUID real e o fallback
  `hd0,gpt1`; sem isso, quando a busca por UUID falhava, a HP mostrava
  “Reset System” / modo recovery.
- **Menu do GRUB com 10 segundos** (`GRUB_TIMEOUT=10`,
  `GRUB_TIMEOUT_STYLE=menu`) para permitir escolher outra entrada.
- **ISO mais leve**: as imagens do Waydroid (~2,3 GB) ficam fora da ISO; o Waydroid continua instalado e `sudo waydroid init` baixa-as quando necessário.
- **EFI/GRUB corrigidos**: apenas `Boot0000 Anymous` e `Boot0001 Anymous (fallback)`, ambos na ESP, ordem `0000,0001`.
- **Primeiro boot ajustado**: o `anymous-firstboot.service` roda somente no sistema instalado, reaplica o layout e remove restos do live.

---

## Conteúdo

- Desktop Cutefish com tema MacTahoe, wallpaper próprio e Plymouth temático.
- Navegador Helium, KeePassXC, Monero GUI, Tor Browser, Wireshark, entre outros apps.
- Ferramentas de rede, web, senhas, Wi-Fi, forense e Android.
- Waydroid com Android x86_64 (imagens MAINLINE) para apps Android; se as imagens não estiverem presentes, inicialize com `sudo waydroid init`.
- Sem usuários embutidos além do `live` (ISO) e do usuário criado na instalação.
- `anymous-cleanup` idempotente: não apaga autologin e não duplica entradas EFI.

### Ferramentas incluídas

**Rede e reconhecimento:** nmap, masscan, netcat-openbsd, socat, tcpdump, tshark, hping3, python3-scapy, whois, bind9-dnsutils, ldnsutils, proxychains4, smbclient.

**Web:** sqlmap, nikto, gobuster, ffuf, whatweb, wafw00f, dirb, wfuzz, recon-ng, sslscan, testssl.sh.

**Senhas e credenciais:** hydra, medusa, john, hashcat, crunch, cewl, chntpw, fcrackzip, pdfcrack, python3-impacket, python3-pwntools.

**Wi-Fi:** aircrack-ng, macchanger, reaver, bully, pixiewps, hcxdumptool, hcxtools, cowpatty, mdk4, wifite, bettercap.

**Forense e engenharia reversa:** binwalk, yara, python3-yara, foremost, sleuthkit, gdb, apktool.

**Android:** adb, fastboot, apktool, Waydroid.

**Outros:** zphisher, Metasploit, rdpdump, dsniff, nbtscan, ettercap-text-only, NSA basics (DCP, MADCert, enigma-simulator, XORSATFilter) e FDR SYSTEM 1.6.11 via `.deb` oficial.

> Use essas ferramentas apenas em sistemas que você possui ou tem autorização explícita para testar.

---

## App de transferência (Anymous ISO Downloader)

A app **Anymous ISO Downloader 1.0.2** transfere a ISO Anymous do GitHub em
paralelo, com retoma, junção das partes e verificação SHA-256. Está incluída
no sistema live e também pode ser instalada no sistema em disco.

Os artefactos estão na release `v18.1-r4`:

| Ficheiro | Plataforma |
|---|---|
| [`anymous-iso-downloader_1.0.2_amd64.deb`](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/anymous-iso-downloader_1.0.2_amd64.deb) | Debian/Anymous |
| [`Anymous-ISO-Downloader-1.0.2-Setup.exe`](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/Anymous-ISO-Downloader-1.0.2-Setup.exe) | instalador Windows x64 |
| [`Anymous-ISO-Downloader-1.0.2-win64.zip`](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/Anymous-ISO-Downloader-1.0.2-win64.zip) | Windows x64 portátil |

Os hashes dos artefactos estão em
[`SHA256SUMS.txt`](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/SHA256SUMS.txt).

No Anymous/Debian:

```bash
sudo apt install ./anymous-iso-downloader_1.0.2_amd64.deb
```

---

## Baixar ISO

A ISO 18.1-r5 tem **4,42 GiB** (4.747.051.008 bytes). O GitHub limita cada
arquivo de release a 2 GiB, por isso a ISO é publicada em **3 partes** que
devem ser baixadas e unidas:

**<https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r5>**

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-18.1-r5-amd64.iso.part-00` | 1.992.294.400 bytes | `1d6f3bdb034be1847d826be7474347a1d935a1b541ce2f3e4d5d8ea546fc4e29` |
| `Anymous-18.1-r5-amd64.iso.part-01` | 1.992.294.400 bytes | `8e14783f74575599e9e376f917731842be9eb8584696c0df0047453e189b579e` |
| `Anymous-18.1-r5-amd64.iso.part-02` | 762.462.208 bytes | `ffd45c788689ee5a175566d217dcae6f9e6da1becdd31d4b29b95c4f8c81b699` |
| **ISO completa (após juntar)** | **4.747.051.008 bytes** | **`2ff66e57c6363afb9f6944a0d4200752b04b0a46224530fc613ab526a2045ced`** |

O guia completo, com comandos para Linux, macOS e Windows, está em
[`docs/BAIXAR-ISO.md`](docs/BAIXAR-ISO.md).

### Baixar pelo terminal

```bash
BASE=https://github.com/anymousdark/anymous-os/releases/download/v18.1-r5
mkdir -p ~/Downloads/anymous-18.1-r5 && cd ~/Downloads/anymous-18.1-r5
curl -fL -O "$BASE/Anymous-18.1-r5-amd64.iso.part-00"
curl -fL -O "$BASE/Anymous-18.1-r5-amd64.iso.part-01"
curl -fL -O "$BASE/Anymous-18.1-r5-amd64.iso.part-02"
curl -fL -O "$BASE/SHA256SUMS.parts"
sha256sum -c SHA256SUMS.parts
cat Anymous-18.1-r5-amd64.iso.part-* > Anymous-18.1-r5-amd64.iso
sha256sum Anymous-18.1-r5-amd64.iso
```

O hash final tem de ser
`2ff66e57c6363afb9f6944a0d4200752b04b0a46224530fc613ab526a2045ced`.
No Windows, use `copy /b`; no macOS, use `shasum -a 256`.

### Script pronto

O repositório inclui `scripts/baixar-iso.sh`, que baixa, verifica as partes,
junta e confere o SHA256 final:

```bash
curl -fL -O https://github.com/anymousdark/anymous-os/releases/download/v18.1-r5/baixar-iso.sh
bash baixar-iso.sh
```

O destino padrão é `./anymous-18.1-r5`; passe outro diretório como primeiro
argumento se quiser.

### Gravar no Ventoy

1. Monte o pendrive Ventoy.
2. Copie a ISO **como arquivo** para a raiz do pendrive. **Nunca use `dd`** para “gravar” a ISO no Ventoy.
3. Confira o SHA256 do arquivo copiado com o valor acima.
4. Boot pelo menu do Ventoy e escolha `Anymous 18.1`.

O volume interno da ISO é `OA_LIVE` e não deve ser alterado: o boot live depende dele.

---

## Build a partir do código

### Pré-requisitos

- Anymous/Debian 13 com o desktop Cutefish já personalizado.
- `penguins-eggs`, `xorriso`, `mksquashfs` e `squashfs-tools`.
- `live-boot`, `live-boot-initramfs-tools`, `live-config` e `live-tools`.
- Cerca de 20 GB livres em `/home/eggs` (o `eggs` reserva 2× o tamanho
  estimado da ISO) e 4 GB de RAM.

> **Importante:** sem o `live-boot` no initramfs o ISO não encontra o sistema live e o computador reinicia em loop. O script instala e verifica esses pacotes antes de gerar a imagem.

### Comando atual (penguins-eggs)

```bash
git clone https://github.com/anymousdark/anymous-os.git
cd anymous-os
sudo ./scripts/build-iso-eggs.sh
```

O script:

1. garante o `live-boot` e regenera o initramfs;
2. remove `/etc/anymous-firstboot-done` e restos de builds antigas;
3. roda `eggs remaster --anonymous --path /home/eggs`;
4. renomeia a imagem para `Anymous-18.1-r5-amd64.iso`;
5. calcula o SHA256 e grava `SHA256SUMS`.

Para copiar para o Ventoy no fim:

```bash
sudo ./scripts/build-iso-eggs.sh --ventoy /run/media/$USER/VENTOY
```

O script usa `cp`, nunca `dd`.

### Método manual (legado da 12.8)

O script `scripts/build-iso.sh` continua no repositório para quem já tem um
rootfs em `~/anymous-root` e a árvore `~/isobuild`. Ele usa `mksquashfs` e
`xorriso` diretamente. O método atual e recomendado é o `build-iso-eggs.sh`.

### Correção dos botões do Cutefish

Os aplicativos do Cutefish desenham a própria barra de título com o
`libcutefish-toolkit`, que posiciona os botões à esquerda. Recompilar o toolkit
exigiria compilar o Skia inteiro. A solução é uma biblioteca pequena que
substitui apenas `WindowHeader::layout()` em tempo de carregamento, deixa o
layout original correr e move o conjunto de botões para a direita no final.

```bash
./scripts/build-cutefish-right.sh /caminho/para/cutefish-toolkit
```

O toolkit precisa estar no commit `111537f` (o mesmo da versão instalada).
O binário pronto está em
`overlay/usr/local/lib/anymous/libcutefish-right.so`.

### Patch do compositor (barra superior)

O binário do Cutefish é ajustado em `MenuBarWindow::updateGeometry()` para
retornar imediatamente. O script `scripts/patch-compositor.sh` localiza o
símbolo, faz backup e aplica o byte `0xC3` (`ret`):

```bash
sudo ./scripts/patch-compositor.sh /caminho/para/cutefish-compositor
```

---

## Estrutura do repositório

```text
.
├── README.md
├── REGRAS.md
├── SHA256SUMS
├── SHA256SUMS.parts
├── docs/
│   ├── BAIXAR-ISO.md
│   ├── CHANGELOG.md
│   ├── ESTADO-BUILD-18.1.md
│   ├── ESTADO-BUILD-18.1-r3.md
│   ├── ESTADO-BUILD-18.1-r4.md
│   ├── ESTADO-BUILD-18.1-r5.md
│   └── ESTADO-BUILD.md          # histórico da 12.8
├── overlay/                     # camada aplicada sobre o sistema
│   ├── etc/
│   └── usr/
├── scripts/
│   ├── apply-overlay.sh
│   ├── baixar-iso.sh
│   ├── build-cutefish-right.sh
│   ├── build-iso-eggs.sh
│   ├── build-iso.sh             # método manual legado
│   ├── patch-compositor.sh
│   └── split-iso.sh
└── src/
    └── cutefish-right.cpp
```

Não são versionados no Git: ISOs, `filesystem.squashfs`, rootfs, backups,
`.deb` e dados pessoais. A ISO fica nos **assets da release**, dividida em
partes; o Git guarda apenas fontes, scripts, documentação e hashes.

---

## Waydroid

O Waydroid é instalado a partir do repositório oficial (`repo.waydro.id`, trixie) e usa:

- imagens em `/usr/share/waydroid-extra/images`;
- dados de sistema em `/var/lib/waydroid`;
- dados do usuário em `~/.local/share/waydroid`;
- `lxc` e `iptables` como dependências.

> **Imagens fora da ISO (18.1-r5):** para reduzir o tamanho, as imagens em
> `/var/lib/waydroid/images` (~2,3 GB) não são incluídas na ISO. O pacote
> continua instalado; na primeira utilização execute `sudo waydroid init`
> (requer internet). O sistema instalado em disco mantém as imagens que já tem.

O serviço `waydroid-container.service` fica **desabilitado no boot**. Para abrir:

```bash
anymous-waydroid
```

ou use o atalho **Waydroid (Anymous)** no menu/launchpad. O script inicia o container e a sessão somente quando chamado.

O módulo `loop` é carregado no boot por `/etc/modules-load.d/waydroid.conf`.
Sem ele, o container falha com `failed to setup loop device` ao montar
`system.img` depois de reiniciar.

### MB WhatsApp (dispositivo complementar)

No sistema instalado, o **MB WhatsApp 3.4.3** (`com.whatsamb`, base
2.26.42.74) está instalado e usa o `libndk` (ARM no Android x86_64). Para
associar como segundo dispositivo:

```bash
anymous-waydroid
waydroid shell -- am start -W -n com.whatsamb/com.whatsapp.Main
```

Escolha **Associar como dispositivo complementar** no MB e leia o QR com o
telefone principal. O QR expira ao reiniciar o Waydroid; gere outro se preciso.

> O APK do MB não é incluído na ISO porque as imagens do Waydroid ficam fora
> dela. Ele permanece instalado no sistema em disco; numa instalação nova,
> instale o APK manualmente depois de `sudo waydroid init`.

---

## Estado, regras e histórico

- [`REGRAS.md`](REGRAS.md): regras de versão, build, NVRAM e preservação de partições.
- [`docs/ESTADO-BUILD-18.1-r5.md`](docs/ESTADO-BUILD-18.1-r5.md): estado detalhado da revisão 18.1-r5 (instalador Anymous no live, app 1.0.2, `trust-desktop.sh`).
- [`docs/ESTADO-BUILD-18.1-r4.md`](docs/ESTADO-BUILD-18.1-r4.md): estado detalhado da revisão 18.1-r4 (loop “Reset System”, menu de 10 s, `loop` do Waydroid, build e testes).
- [`docs/ESTADO-BUILD-18.1-r3.md`](docs/ESTADO-BUILD-18.1-r3.md): estado da revisão 18.1-r3 (stub `EFI/BOOT`, imagens do Waydroid fora da ISO).
- [`docs/ESTADO-BUILD-18.1.md`](docs/ESTADO-BUILD-18.1.md): estado detalhado da build 18.1, correções e testes.
- [`docs/ESTADO-BUILD.md`](docs/ESTADO-BUILD.md): estado histórico da 12.8.
- [`docs/CHANGELOG.md`](docs/CHANGELOG.md): resumo por versão.

---

## Créditos

Anymous é montada sobre o trabalho de projetos incríveis: **Debian**, **CutefishOS**, **penguins-eggs**, **Waydroid**, **LineageOS/Waydroid images** e toda a comunidade de software livre.

## Aviso

Anymous é distribuída como está, sem garantia. As ferramentas incluídas são para uso legítimo, em ambientes próprios ou autorizados. Você é responsável pelo uso.
