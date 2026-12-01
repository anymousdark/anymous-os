# Anymous 12.8 "Tahoe"

**Uma distro Linux leve, privada e pronta para testes de segurança — baseada em Debian 13 (trixie) e Cutefish.**

Anymous é uma ISO híbrida BIOS/UEFI feita para rodar direto do pendrive (Ventoy) ou ser instalada em disco. O foco é ter um desktop simples e rápido, com privacidade por padrão e um conjunto de ferramentas ofensivas/forenses já disponível, sem transformar o sistema em um labirinto de configs.

**Repositório oficial:** <https://github.com/anymousdark/anymous-os>  
**Release 12.8:** <https://github.com/anymousdark/anymous-os/releases/tag/v12.8>

[![Baixar ISO](https://img.shields.io/badge/Baixar%20ISO-12.8-2ea44f?style=for-the-badge&logo=github)](https://github.com/anymousdark/anymous-os/releases/tag/v12.8)

> **Versão atual:** 12.8 "Tahoe"
> **Base:** Debian 13 trixie + Cutefish (Wayland)
> **Volume da ISO:** `OA_LIVE`
> **Boot:** BIOS legado + UEFI

---

## Destaques da 12.8

- **Barra superior removida** do compositor: as janelas usam a tela inteira, sem faixa reservada e sem painel aparecendo no topo.
- **Dock sempre visível**, com os botões de janela à direita (`:minimize,maximize,close`).
- **Waydroid 1.6.3 sob demanda:** Android em container. No sistema instalado, as imagens e os dados já foram migrados. O serviço **não arranca no boot**; abre pelo atalho “Waydroid (Anymous)” quando você quiser.
- **Pacote maior de ferramentas de hacking e forense** (lista abaixo), mantendo zphisher, Metasploit, Nikto, rdpdump, NSA básicas e FDR SYSTEM 1.6.11.
- **Instalador com identidade própria:** `--bootloader-id=anymous`; sem entradas `debian` sobrando no ESP.
- **NVRAM limpa:** apenas `Boot0000 Ubuntu` e `Boot0001 Anymous`, com `BootOrder: 0001,0000`.

---

## Conteúdo

- Desktop Cutefish com tema MacTahoe, wallpaper próprio e Plymouth temático.
- Navegador Chromium, KeePassXC, Monero GUI, Tor Browser, Wireshark, Helium, entre outros apps.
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

A ISO 12.8 está publicada nos **assets da release**, dividida em duas partes
porque o GitHub limita cada arquivo de release a 2 GiB:

**<https://github.com/anymousdark/anymous-os/releases/tag/v12.8>**

O guia completo, com comandos para Linux, macOS e Windows, está em
[`docs/BAIXAR-ISO.md`](docs/BAIXAR-ISO.md).

```text
Anymous-12.8-amd64.iso.part1  (1,86 GiB)
Anymous-12.8-amd64.iso.part2  (1,29 GiB)
Anymous-12.8-amd64.iso        (3,14 GiB após juntar)
SHA256: 1a9ee16d5865103f195c3aaa9275c87f9890d6e18a27fb323ef38bd29d751d94
```

### Baixar pelo terminal

O script abaixo baixa as duas partes, confere os hashes, junta e valida a ISO
completa:

```bash
curl -fL -O https://github.com/anymousdark/anymous-os/releases/download/v12.8/baixar-iso.sh
bash baixar-iso.sh
```

Ou manualmente:

```bash
BASE=https://github.com/anymousdark/anymous-os/releases/download/v12.8
curl -fL -O "$BASE/Anymous-12.8-amd64.iso.part1"
curl -fL -O "$BASE/Anymous-12.8-amd64.iso.part2"
curl -fL -O "$BASE/SHA256SUMS.parts"
sha256sum -c SHA256SUMS.parts
cat Anymous-12.8-amd64.iso.part1 Anymous-12.8-amd64.iso.part2 > Anymous-12.8-amd64.iso
sha256sum Anymous-12.8-amd64.iso
```

O hash final tem de ser
`1a9ee16d5865103f195c3aaa9275c87f9890d6e18a27fb323ef38bd29d751d94`.
No Windows, use `copy /b`; no macOS, use `shasum -a 256`. Todos os detalhes
estão em [`docs/BAIXAR-ISO.md`](docs/BAIXAR-ISO.md).

### Scripts fixos da release

Estes scripts também ficam anexados à release `v12.8`, além de estarem no
diretório `scripts/` do repositório:

| Script | O que faz | Download fixo |
|---|---|---|
| `baixar-iso.sh` | Baixa as 2 partes, confere os hashes, junta e valida a ISO | [baixar](https://github.com/anymousdark/anymous-os/releases/download/v12.8/baixar-iso.sh) |
| `build-iso.sh` | Reconstrói a ISO a partir do rootfs e da árvore `~/isobuild` | [baixar](https://github.com/anymousdark/anymous-os/releases/download/v12.8/build-iso.sh) |
| `patch-compositor.sh` | Aplica o patch da barra superior no `cutefish-compositor` | [baixar](https://github.com/anymousdark/anymous-os/releases/download/v12.8/patch-compositor.sh) |

### Gravar no Ventoy

1. Monte o pendrive Ventoy.
2. Copie a ISO **como arquivo** para a raiz do pendrive. **Nunca use `dd`** para “gravar” a ISO no Ventoy.
3. Confira o SHA256 do arquivo copiado com o valor acima.
4. Boot pelo menu do Ventoy e escolha `Anymous 12.8`.

O volume interno da ISO é `OA_LIVE` e não deve ser alterado: o boot live depende dele.

---

## Build a partir do código

### Pré-requisitos

- Debian 13 (trixie) ou derivado, com `squashfs-tools`, `xorriso`, `rsync` e `git`.
- Um rootfs já preparado em `~/anymous-root` (o script não baixa nem instala pacotes por você).
- Uma árvore de ISO em `~/isobuild` com `isolinux/`, `boot/`, `EFI/` e `live/`.
- `~/isohdpfx.bin` (MBR híbrido).
- ~10 GB livres e pelo menos 3,4 GB de RAM; **não rode builds/QEMU em paralelo**.

### Comando

```bash
git clone https://github.com/anymousdark/anymous-os.git
cd anymous-os
sudo ./scripts/build-iso.sh 12.8
```

O script:

1. remove cache de `.deb` e listas do APT do rootfs;
2. gera `live/filesystem.squashfs` com `mksquashfs -processors 1`;
3. monta a ISO híbrida com `xorriso`;
4. calcula o SHA256 e grava `SHA256SUMS`.

Se quiser copiar para o Ventoy depois:

```bash
./scripts/build-iso.sh 12.8 --ventoy /run/media/$USER/VENTOY
```

O script usa `cp`, nunca `dd`.

### Patch do compositor (barra superior)

O binário do Cutefish é ajustado em `MenuBarWindow::updateGeometry()` para retornar imediatamente. O script `scripts/patch-compositor.sh` localiza o símbolo, faz backup e aplica o byte `0xC3` (`ret`):

```bash
sudo ./scripts/patch-compositor.sh /caminho/para/cutefish-compositor
```

Detalhes dos offsets e do histórico ficam em [`docs/ESTADO-BUILD.md`](docs/ESTADO-BUILD.md).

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
│   └── ESTADO-BUILD.md
└── scripts/
    ├── baixar-iso.sh
    ├── build-iso.sh
    └── patch-compositor.sh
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
- [`docs/ESTADO-BUILD.md`](docs/ESTADO-BUILD.md): estado detalhado do build, offsets do compositor e correções anteriores.
- [`docs/CHANGELOG.md`](docs/CHANGELOG.md): resumo por versão.

---

## Créditos

Anymous é montada sobre o trabalho de projetos incríveis: **Debian**, **CutefishOS**, **penguins-eggs**, **Waydroid**, **LineageOS/Waydroid images** e toda a comunidade de software livre.

## Aviso

Anymous é distribuída como está, sem garantia. As ferramentas incluídas são para uso legítimo, em ambientes próprios ou autorizados. Você é responsável pelo uso.
