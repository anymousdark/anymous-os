<div align="center">

<img src="docs/assets/banner-animated.svg" width="100%" alt="Anymous 18.5 Skoll Night">

[![Release](https://img.shields.io/badge/release-18.5--mini-e28d33?style=flat-square)](https://github.com/anymousdark/anymous-os/releases)
[![Base](https://img.shields.io/badge/base-Debian%2013.8%20%2B%20Cutefish-1b1f29?style=flat-square)](#)
[![Boot](https://img.shields.io/badge/boot-BIOS%20%2B%20UEFI-4a5568?style=flat-square)](#)
[![ISO](https://img.shields.io/badge/ISO-OA__LIVE-f6b25c?style=flat-square)](#)

[![Baixar ISO](https://img.shields.io/badge/Baixar%20ISO-2%2C34%20GiB-2ea44f?style=for-the-badge&logo=github)](https://github.com/anymousdark/anymous-os/releases)
[![App gráfica](https://img.shields.io/badge/App-gr%C3%A1fica-f6b25c?style=for-the-badge&logo=electron)](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/anymous-iso-downloader_1.0.2_amd64.deb)

### Quer a ISO sem usar o script?

[![Linux .deb](https://img.shields.io/badge/Linux-.deb-f6b25c?style=for-the-badge&logo=debian&logoColor=white)](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/anymous-iso-downloader_1.0.2_amd64.deb)
[![Windows Setup](https://img.shields.io/badge/Windows-Setup.exe-1b1f29?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/Anymous-ISO-Downloader-1.0.2-Setup.exe)
[![Windows portátil](https://img.shields.io/badge/Windows-Port%C3%A1til-4a5568?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/Anymous-ISO-Downloader-1.0.2-win64.zip)
[![Hashes](https://img.shields.io/badge/Hashes-SHA256SUMS.txt-2ea44f?style=for-the-badge&logo=checkmarx&logoColor=white)](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/SHA256SUMS.txt)

<sub>Anymous ISO Downloader 1.0.2 · também incluída no sistema live</sub>

</div>

Anymous é uma ISO híbrida BIOS/UEFI feita para rodar direto do pendrive
(Ventoy) ou ser instalada em disco. O foco é um desktop simples e rápido, com
privacidade por padrão e um conjunto de ferramentas ofensivas/forenses já
disponível, sem transformar o sistema num labirinto de configs.

| | |
|---|---|
| **Base** | Debian 13.8 (trixie) |
| **Desktop** | Cutefish (Wayland) |
| **Kernel** | 6.12 (Debian) |
| **Boot** | BIOS legado + UEFI (El Torito) |
| **Volume da ISO** | `OA_LIVE` |
| **ISO completa (18.1-r5)** | 4,42 GiB · 3 partes |
| **ISO mini (18.5-mini)** | 2,31 GiB |

**Repositório oficial:** <https://github.com/anymousdark/anymous-os>

---

## ✨ Destaques

### Edição mini

A **18.5-mini** tem 2,31 GiB: a maioria das ferramentas de hacking e os
grandes bundles saem do live, mas ficam o desktop Cutefish, o instalador, o
Waydroid, o Encrypt, o Helium, o Wireshark, o nmap, o wifite, o zphisher, o
Neovim, o Monero e o FDR. Ver [`docs/ESTADO-BUILD-18.5-mini.md`](docs/ESTADO-BUILD-18.5-mini.md).

### Gestor de ficheiros próprio

O **Anymous Ficheiros** (`anymous-files`, GTK3): ícones por tipo de ficheiro,
compressão ZIP/TAR, encriptação GPG AES-256, propriedades e pesquisa. Corre
como administrador através de `pkexec`.

### Instalador Anymous no live

O **Cutefish Installer** foi recompilado com branding Anymous (textos, ícone,
tema GRUB e label da partição). O `grub-install` usa
`--bootloader-id=anymous` — nunca `EFI/debian` — e o pacote é removido pelo
próprio instalador no sistema destino.

### App de transferência 1.0.2

O **Anymous ISO Downloader** está incluído no live: transfere as partes em
paralelo (32 chunks por parte), com timeouts curtos e retry com backoff máximo
de 8 s. Também está disponível para Linux e Windows em
[App gráfica](#app-gráfica).

### Desktop Cutefish afinado

- Botões de janela à direita (`:minimize,maximize,close`) no Qt, GTK 3/4 e nos apps Cutefish.
- Barra superior removida do compositor: as janelas usam a tela inteira.
- Dock sempre visível, com os botões à direita.
- Correção dos apps Cutefish por `LD_PRELOAD` (sem recompilar o toolkit nem o Skia).

### Waydroid e Android

- **Waydroid sob demanda**: o serviço fica desabilitado no boot.
- O módulo `loop` é carregado por `/etc/modules-load.d/waydroid.conf`; sem
  isso o container falha com “failed to setup loop device”.
- **MB WhatsApp 3.4.3** (`com.whatsamb`) instalado via `libndk`.

### Boot robusto

- ISO construída com `live-boot` no initramfs.
- Stubs `EFI/anymous/grub.cfg` e `EFI/BOOT/grub.cfg` com o UUID real e o
  fallback `hd0,gpt1` (evita o loop “Reset System” da HP).
- Menu do GRUB com 10 segundos.
- NVRAM: apenas `Boot0000 Anymous` e `Boot0001 Anymous (fallback)`, na ESP.

### Outros

- **`trust-desktop.sh` corrigido**: removido o `exit 0` prematuro.
- **Chromium removido**: **Helium 0.22.7.1** é o navegador padrão.
- **Imagens do Waydroid fora da ISO** (~2,3 GB); `sudo waydroid init` baixa-as.
- **Primeiro boot ajustado**: `anymous-firstboot.service` só roda no sistema
  instalado e remove restos do live.

---

## 📦 Conteúdo

- Desktop Cutefish com tema MacTahoe, wallpaper próprio e Plymouth temático.
- Navegador Helium, KeePassXC, Monero GUI, Tor Browser, Wireshark, entre outros.
- Ferramentas de rede, web, senhas, Wi-Fi, forense e Android.
- Waydroid com Android x86_64 (imagens MAINLINE) para apps Android.
- Sem usuários embutidos além do `live` (ISO) e do usuário criado na instalação.
- `anymous-cleanup` idempotente: não apaga autologin e não duplica entradas EFI.

### 🛠️ Ferramentas incluídas

| Categoria | Ferramentas |
|---|---|
| **Rede e reconhecimento** | nmap, masscan, netcat-openbsd, socat, tcpdump, tshark, hping3, python3-scapy, whois, bind9-dnsutils, ldnsutils, proxychains4, smbclient |
| **Web** | sqlmap, nikto, gobuster, ffuf, whatweb, wafw00f, dirb, wfuzz, recon-ng, sslscan, testssl.sh |
| **Senhas e credenciais** | hydra, medusa, john, hashcat, crunch, cewl, chntpw, fcrackzip, pdfcrack, python3-impacket, python3-pwntools |
| **Wi-Fi** | aircrack-ng, macchanger, reaver, bully, pixiewps, hcxdumptool, hcxtools, cowpatty, mdk4, wifite, bettercap |
| **Forense e engenharia reversa** | binwalk, yara, python3-yara, foremost, sleuthkit, gdb, apktool |
| **Android** | adb, fastboot, apktool, Waydroid |
| **Outros** | zphisher, Metasploit, rdpdump, dsniff, nbtscan, ettercap-text-only, NSA basics (DCP, MADCert, enigma-simulator, XORSATFilter) e FDR SYSTEM 1.6.11 via `.deb` oficial |

> [!WARNING]
> Use essas ferramentas apenas em sistemas que você possui ou tem autorização
> explícita para testar.

---

## ⬇️ Download

### ISO completa · 18.1-r5

A ISO 18.1-r5 tem **4,42 GiB** (4.747.051.008 bytes). O GitHub limita cada
arquivo de release a 2 GiB, por isso é publicada em **3 partes** que devem ser
baixadas e unidas.

**Release:** <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r5>

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-18.1-r5-amd64.iso.part-00` | 1.992.294.400 bytes | `1d6f3bdb034be1847d826be7474347a1d935a1b541ce2f3e4d5d8ea546fc4e29` |
| `Anymous-18.1-r5-amd64.iso.part-01` | 1.992.294.400 bytes | `8e14783f74575599e9e376f917731842be9eb8584696c0df0047453e189b579e` |
| `Anymous-18.1-r5-amd64.iso.part-02` | 762.462.208 bytes | `ffd45c788689ee5a175566d217dcae6f9e6da1becdd31d4b29b95c4f8c81b699` |
| **ISO completa (após juntar)** | **4.747.051.008 bytes** | **`2ff66e57c6363afb9f6944a0d4200752b04b0a46224530fc613ab526a2045ced`** |

O guia completo, com comandos para Linux, macOS e Windows, está em
[`docs/BAIXAR-ISO.md`](docs/BAIXAR-ISO.md).

### ISO mini · 18.5-mini

A ISO mini tem **2,31 GiB** (2.475.753.472 bytes): desktop Cutefish completo,
instalador Anymous e o gestor de ficheiros Encrypt, sem a maioria das
ferramentas de hacking (ficam as apps escolhidas: Helium, Wireshark, nmap,
wifite, zphisher, Neovim, Monero, FDR, tor).

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-18.5-mini-amd64.iso` | 2.475.753.472 bytes | `eb6ae5da0ff492efcf860b079066be891d569b67d56679954ae20d8101bf7333` |

> A publicação da mini no GitHub está pendente do upload das partes; até lá a
> ISO é distribuída pelo Ventoy.

<details>
<summary><b>Baixar pelo terminal</b></summary>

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

</details>

<details>
<summary><b>Script pronto</b></summary>

```bash
curl -fL -O https://github.com/anymousdark/anymous-os/releases/download/v18.1-r5/baixar-iso.sh
bash baixar-iso.sh
```

O destino padrão é `./anymous-18.1-r5`; passe outro diretório como primeiro
argumento se quiser.

</details>

### App gráfica

A app **Anymous ISO Downloader 1.0.2** transfere, junta e verifica a ISO com
interface gráfica. Está incluída no sistema live e também pode ser instalada
no sistema em disco.

| Ficheiro | Plataforma |
|---|---|
| [`anymous-iso-downloader_1.0.2_amd64.deb`](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/anymous-iso-downloader_1.0.2_amd64.deb) | Debian/Anymous |
| [`Anymous-ISO-Downloader-1.0.2-Setup.exe`](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/Anymous-ISO-Downloader-1.0.2-Setup.exe) | instalador Windows x64 |
| [`Anymous-ISO-Downloader-1.0.2-win64.zip`](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/Anymous-ISO-Downloader-1.0.2-win64.zip) | Windows x64 portátil |

Hashes em
[`SHA256SUMS.txt`](https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/SHA256SUMS.txt).

No Anymous/Debian:

```bash
sudo apt install ./anymous-iso-downloader_1.0.2_amd64.deb
```

---

## 💽 Gravar no Ventoy

1. Monte o pendrive Ventoy.
2. Copie a ISO **como arquivo** para a raiz do pendrive.
3. Confira o SHA256 do arquivo copiado com o valor acima.
4. Boot pelo menu do Ventoy e escolha `Anymous 18.1`.

> [!CAUTION]
> **Nunca use `dd`** para “gravar” a ISO no Ventoy: o Ventoy precisa do
> arquivo intacto, não do conteúdo bruto no início do disco.

O volume interno da ISO é `OA_LIVE` e não deve ser alterado: o boot live
depende dele.

---

## 🏗️ Build

### Pré-requisitos

- Anymous/Debian 13 com o desktop Cutefish já personalizado.
- `penguins-eggs`, `xorriso`, `mksquashfs` e `squashfs-tools`.
- `live-boot`, `live-boot-initramfs-tools`, `live-config` e `live-tools`.
- Cerca de 20 GB livres em `/home/eggs` (o `eggs` reserva 2× o tamanho
  estimado da ISO) e 4 GB de RAM.

> [!IMPORTANT]
> Sem o `live-boot` no initramfs a ISO não encontra o sistema live e o
> computador reinicia em loop. O script instala e verifica esses pacotes antes
> de gerar a imagem.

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
4. renomeia a imagem para `Anymous-18.5-mini-amd64.iso`;
5. calcula o SHA256 e grava `SHA256SUMS`.

Para copiar para o Ventoy no fim:

```bash
sudo ./scripts/build-iso-eggs.sh --ventoy /run/media/$USER/VENTOY
```

O script usa `cp`, nunca `dd`.

<details>
<summary><b>Método manual (legado da 12.8)</b></summary>

O script `scripts/build-iso.sh` continua no repositório para quem já tem um
rootfs em `~/anymous-root` e a árvore `~/isobuild`. Ele usa `mksquashfs` e
`xorriso` diretamente. O método atual e recomendado é o `build-iso-eggs.sh`.

</details>

<details>
<summary><b>Correção dos botões do Cutefish</b></summary>

Os apps do Cutefish desenham a própria barra de título com o
`libcutefish-toolkit`, que posiciona os botões à esquerda. Recompilar o toolkit
exigiria compilar o Skia inteiro. A solução é uma biblioteca pequena que
substitui apenas `WindowHeader::layout()` em tempo de carregamento, deixa o
layout original correr e move o conjunto de botões para a direita no final.

```bash
./scripts/build-cutefish-right.sh /caminho/para/cutefish-toolkit
```

O toolkit precisa estar no commit `111537f` (o mesmo da versão instalada). O
binário pronto está em `overlay/usr/local/lib/anymous/libcutefish-right.so`.

</details>

<details>
<summary><b>Patch do compositor (barra superior)</b></summary>

O binário do Cutefish é ajustado em `MenuBarWindow::updateGeometry()` para
retornar imediatamente. O script `scripts/patch-compositor.sh` localiza o
símbolo, faz backup e aplica o byte `0xC3` (`ret`):

```bash
sudo ./scripts/patch-compositor.sh /caminho/para/cutefish-compositor
```

</details>

---

## 🤖 Waydroid

O Waydroid é instalado a partir do repositório oficial (`repo.waydro.id`,
trixie) e usa:

- imagens em `/usr/share/waydroid-extra/images`;
- dados de sistema em `/var/lib/waydroid`;
- dados do usuário em `~/.local/share/waydroid`;
- `lxc` e `iptables` como dependências.

> [!NOTE]
> **Imagens fora da ISO:** para reduzir o tamanho, as imagens em
> `/var/lib/waydroid/images` (~2,3 GB) não são incluídas. O pacote continua
> instalado; na primeira utilização execute `sudo waydroid init` (requer
> internet). O sistema instalado em disco mantém as imagens que já tem.

O serviço `waydroid-container.service` fica **desabilitado no boot**. Para abrir:

```bash
anymous-waydroid
```

Ou use o atalho **Waydroid (Anymous)** no menu/launchpad. O script inicia o
container e a sessão somente quando chamado. O módulo `loop` é carregado no
boot por `/etc/modules-load.d/waydroid.conf`.

### MB WhatsApp (dispositivo complementar)

No sistema instalado, o **MB WhatsApp 3.4.3** (`com.whatsamb`, base
2.26.42.74) usa o `libndk` (ARM no Android x86_64). Para associar como segundo
dispositivo:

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

## 📁 Estrutura do repositório

```text
.
├── README.md
├── REGRAS.md
├── SHA256SUMS
├── SHA256SUMS.iso
├── SHA256SUMS.mini
├── SHA256SUMS.parts
├── docs/
│   ├── assets/banner.svg
│   ├── BAIXAR-ISO.md
│   ├── CHANGELOG.md
│   ├── ESTADO-BUILD-18.1.md
│   ├── ESTADO-BUILD-18.1-r3.md
│   ├── ESTADO-BUILD-18.1-r4.md
│   ├── ESTADO-BUILD-18.1-r5.md
│   ├── ESTADO-BUILD-18.5-mini.md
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

## 📚 Documentação

- [`REGRAS.md`](REGRAS.md): regras de versão, build, NVRAM e preservação de partições.
- [`docs/ESTADO-BUILD-18.5-mini.md`](docs/ESTADO-BUILD-18.5-mini.md): estado da revisão 18.5-mini (edição mini, gestor de ficheiros GTK).
- [`docs/ESTADO-BUILD-18.1-r5.md`](docs/ESTADO-BUILD-18.1-r5.md): estado da revisão 18.1-r5 (instalador Anymous no live, app 1.0.2, `trust-desktop.sh`).
- [`docs/ESTADO-BUILD-18.1-r4.md`](docs/ESTADO-BUILD-18.1-r4.md): estado da revisão 18.1-r4 (loop “Reset System”, menu de 10 s, `loop` do Waydroid).
- [`docs/ESTADO-BUILD-18.1-r3.md`](docs/ESTADO-BUILD-18.1-r3.md): estado da revisão 18.1-r3 (stub `EFI/BOOT`, imagens do Waydroid fora da ISO).
- [`docs/ESTADO-BUILD-18.1.md`](docs/ESTADO-BUILD-18.1.md): estado detalhado da build 18.1.
- [`docs/ESTADO-BUILD.md`](docs/ESTADO-BUILD.md): estado histórico da 12.8.
- [`docs/CHANGELOG.md`](docs/CHANGELOG.md): resumo por versão.

---

## 🙏 Créditos

Anymous é montada sobre o trabalho de projetos incríveis: **Debian**,
**CutefishOS**, **penguins-eggs**, **Waydroid**, **LineageOS/Waydroid images**
e toda a comunidade de software livre.

## ⚠️ Aviso

Anymous é distribuída como está, sem garantia. As ferramentas incluídas são
para uso legítimo, em ambientes próprios ou autorizados. Você é responsável
pelo uso.
