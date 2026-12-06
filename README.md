# Anymous 18.1 "Tahoe"

**Uma distro Linux leve, privada e pronta para testes de segurança — baseada em Debian 13 (trixie) e Cutefish.**

Anymous é uma ISO híbrida BIOS/UEFI feita para rodar direto do pendrive (Ventoy) ou ser instalada em disco. O foco é ter um desktop simples e rápido, com privacidade por padrão e um conjunto de ferramentas ofensivas/forenses já disponível, sem transformar o sistema em um labirinto de configs.

**Repositório oficial:** <https://github.com/anymousdark/anymous-os>  
**Release 18.1:** <https://github.com/anymousdark/anymous-os/releases/tag/v18.1>

[![Baixar ISO](https://img.shields.io/badge/Baixar%20ISO-18.1-2ea44f?style=for-the-badge&logo=github)](https://github.com/anymousdark/anymous-os/releases/tag/v18.1)

> **Versão atual:** 18.1 "Tahoe"
> **Base:** Debian 13.8 trixie + Cutefish (Wayland)
> **Volume da ISO:** `OA_LIVE`
> **Boot:** BIOS legado + UEFI

---

## Destaques da 18.1

- **Botões de janela à direita** (`:minimize,maximize,close`) no Qt, no GTK 3/4 e nos aplicativos do Cutefish.
- **Correção dos apps Cutefish** por `LD_PRELOAD`: uma biblioteca pequena substitui apenas `WindowHeader::layout()`, sem recompilar o toolkit nem o Skia.
- **Barra superior removida** do compositor: as janelas usam a tela inteira, sem faixa reservada.
- **Dock sempre visível**, com os botões de janela à direita.
- **Chromium removido** da imagem; **Helium 0.22.7.1** é o navegador padrão.
- **Waydroid sob demanda**: Android em container, com o serviço desabilitado no boot.
- **ISO reconstruída com `live-boot`**: a build anterior reiniciava no boot porque o initramfs não encontrava o sistema live.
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

## Baixar ISO

A ISO 18.1 tem **4,06 GiB** (4.359.979.008 bytes). O GitHub limita cada
arquivo de release a 2 GB, por isso a ISO é publicada em **3 partes** que
devem ser baixadas e unidas:

**<https://github.com/anymousdark/anymous-os/releases/tag/v18.1>**

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-18.1-amd64.iso.part-00` | 1.468.006.400 bytes | `cc25e8284bccd170ad878d86b4c7c68cea7aa87beaae0f21b2d4a861652f9344` |
| `Anymous-18.1-amd64.iso.part-01` | 1.468.006.400 bytes | `66f0ae4d0a7fe41636c2db248b027472388712ea66b6ca525fc86aff22ebe6c3` |
| `Anymous-18.1-amd64.iso.part-02` | 1.423.966.208 bytes | `0d513ebc258ddcf83d784dc542ec1d93e14919448849ef39fa656c51ea851551` |
| **ISO completa (após juntar)** | **4.359.979.008 bytes** | **`727d4124be99912a3320f11fe59c22fd843c2075c22fa038193cbd752aa6f377`** |

O guia completo, com comandos para Linux, macOS e Windows, está em
[`docs/BAIXAR-ISO.md`](docs/BAIXAR-ISO.md).

### Baixar pelo terminal

```bash
BASE=https://github.com/anymousdark/anymous-os/releases/download/v18.1
mkdir -p ~/Downloads/anymous-18.1 && cd ~/Downloads/anymous-18.1
curl -fL -O "$BASE/Anymous-18.1-amd64.iso.part-00"
curl -fL -O "$BASE/Anymous-18.1-amd64.iso.part-01"
curl -fL -O "$BASE/Anymous-18.1-amd64.iso.part-02"
curl -fL -O "$BASE/SHA256SUMS.parts"
sha256sum -c SHA256SUMS.parts
cat Anymous-18.1-amd64.iso.part-* > Anymous-18.1-amd64.iso
sha256sum Anymous-18.1-amd64.iso
```

O hash final tem de ser
`727d4124be99912a3320f11fe59c22fd843c2075c22fa038193cbd752aa6f377`.
No Windows, use `copy /b`; no macOS, use `shasum -a 256`.

### Script pronto

O repositório inclui `scripts/baixar-iso.sh`, que baixa, verifica as partes,
junta e confere o SHA256 final:

```bash
curl -fL -O https://github.com/anymousdark/anymous-os/releases/download/v18.1/baixar-iso.sh
bash baixar-iso.sh
```

O destino padrão é `./anymous-18.1`; passe outro diretório como primeiro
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
- Cerca de 10 GB livres em `/home/eggs` e 4 GB de RAM.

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
4. renomeia a imagem para `Anymous-18.1-amd64.iso`;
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

O serviço `waydroid-container.service` fica **desabilitado no boot**. Para abrir:

```bash
anymous-waydroid
```

ou use o atalho **Waydroid (Anymous)** no menu/launchpad. O script inicia o container e a sessão somente quando chamado.

---

## Estado, regras e histórico

- [`REGRAS.md`](REGRAS.md): regras de versão, build, NVRAM e preservação de partições.
- [`docs/ESTADO-BUILD-18.1.md`](docs/ESTADO-BUILD-18.1.md): estado detalhado da build 18.1, correções e testes.
- [`docs/ESTADO-BUILD.md`](docs/ESTADO-BUILD.md): estado histórico da 12.8.
- [`docs/CHANGELOG.md`](docs/CHANGELOG.md): resumo por versão.

---

## Créditos

Anymous é montada sobre o trabalho de projetos incríveis: **Debian**, **CutefishOS**, **penguins-eggs**, **Waydroid**, **LineageOS/Waydroid images** e toda a comunidade de software livre.

## Aviso

Anymous é distribuída como está, sem garantia. As ferramentas incluídas são para uso legítimo, em ambientes próprios ou autorizados. Você é responsável pelo uso.
