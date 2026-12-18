# Changelog — Anymous

## 18.5-mini "Skoll Night" — 18/12/2026

- ISO mini final: 2.475.753.472 bytes (2,31 GiB), SHA-256
  `eb6ae5da0ff492efcf860b079066be891d569b67d56679954ae20d8101bf7333`.
- Inclui o **Encrypt 2.0.1** (nova UI GTK3, agrupamento por tipo, GPG
  simétrico e assimétrico, assinatura, verificação e gestão de chaves) e o
  **Nautilus v2** (Nautilus 48.3 com ações de encriptação).
- Mantém tor, Helium, Wireshark, Neovim, Monero, nmap, net-tools, zphisher,
  wifite e FDR; remove a maioria das ferramentas de hacking e os bundles
  grandes (Flatpak, Metasploit, AAVMF).
- Serviços que falhavam no boot mascarados: `waydroid-container`,
  `fwupd-refresh`, `speech-dispatcher`, `libvirtd`, `gnome-remote-desktop` e
  `systemd-networkd-wait-online`.
- `/etc/skel` com oh-my-bash e o tema `tutorial`.
- Validada por montagem; boot testado em QEMU na mesma base.

## 18.2-mini "Skoll Night" — 18/12/2026

- Codename da linha 18.x renomeado de "Tahoe" para **"Skoll Night"**.
- Nova edição **mini**: remoção das ferramentas de hacking e de pacotes extra
  dentro do LiveRoot (sem tocar no sistema real), com exclusão de bundles
  grandes (Flatpak, Metasploit, AAVMF) e compressão zstd 19.
- Novo gestor de ficheiros `anymous-files` (GTK3): ícones por tipo de
  ficheiro, ZIP/TAR, encriptação GPG, propriedades e pesquisa; corre como
  administrador via `pkexec`.
- ISO 18.2-mini gerada com `penguins-eggs`: 2.514.124.800 bytes (2,34 GiB),
  SHA-256 `ce996786e6183d2fbfc55533f147801c6b8be4b270440057c0d2579c8dbcda19`.
  Validada: desktop, instalador e app presentes; ferramentas e bundles
  grandes ausentes; um só kernel; `scripts/live` no initrd; sem `EFI/debian`.

## 18.1-r5 "Skoll Night" — 17/12/2026

- Instalador Anymous incluído no sistema live: Cutefish Installer recompilado
  com branding Anymous (textos, ícone, tema GRUB, label da partição) e
  `--bootloader-id=anymous` (nunca `EFI/debian`). O pacote é removido pelo
  próprio instalador no sistema destino.
- Corrigido o `trust-desktop.sh` no live: o `exit 0` prematuro impedia o
  marcador de confiança do lançador no ambiente de trabalho.
- App de transferência Anymous ISO Downloader 1.0.2 incluída no live.
- ISO 18.1-r5 gerada com `penguins-eggs`: 4.747.051.008 bytes (4,42 GiB),
  SHA-256 `2ff66e57c6363afb9f6944a0d4200752b04b0a46224530fc613ab526a2045ced`,
  em 3 partes. ISO montada e verificada: instalador e autostart presentes,
  app 1.0.2, `--bootloader-id=anymous`, `trust-desktop` corrigido,
  `scripts/live` no initrd, sem `EFI/debian` e sem imagens do Waydroid.

## 18.1-r4 "Skoll Night" — 09/12/2026

- Corrigido o loop “Reset System” da HP: os stubs do GRUB passam a usar
  `search.fs_uuid <uuid> root hd0,gpt1`, mantendo um dispositivo de recurso
  quando a busca por UUID falha.
- `anymous-cleanup` atualizado para não reescrever os stubs sem esse fallback.
- GRUB/EFI reinstalado (`shimx64.efi` + `grubx64.efi` assinados) e os dois
  caminhos (`EFI/anymous` e `EFI/BOOT`) uniformizados.
- Menu do GRUB com espera de 10 segundos (`GRUB_TIMEOUT=10`,
  `GRUB_TIMEOUT_STYLE=menu`).
- Waydroid: módulo `loop` carregado no boot através de
  `/etc/modules-load.d/waydroid.conf`; sem isso o container falhava ao montar
  `system.img` com “failed to setup loop device”.
- ISO reconstruída com `libndk`, correção nftables do Waydroid e os ajustes
  acima.
- ISO 18.1-r4 gerada com `penguins-eggs`: 3.897.638.912 bytes (3,63 GiB),
  SHA-256 `fd0a42a0b2c1cdea9e7dec876626bbab8259517b77e8cbdab05f5563d005b3b7`,
  publicada em 2 partes na release `v18.1-r4`.
- ISO montada e verificada: menu GRUB e `isolinux` com 10 segundos,
  `scripts/live` no initrd, `anymous-cleanup` com `hd0,gpt1`, `loop` no
  `waydroid.conf`, nftables com `waydroid0`, Chromium ausente e sem
  `/var/lib/waydroid/images`.

## 18.1-r3 "Skoll Night" — 08/12/2026

- Corrigido o reinício na entrada de fallback: a ESP instalada não tinha
  `EFI/BOOT/grub.cfg`. Se o firmware usasse `\EFI\BOOT\BOOTX64.EFI`, o GRUB
  não encontrava a configuração e o HP reiniciava com "Reset System".
- `anymous-cleanup` passa a escrever, de forma atómica, o stub com o UUID real
  da raiz (`findmnt`) tanto em `EFI/anymous/grub.cfg` como em
  `EFI/BOOT/grub.cfg`. O stub antigo em `EFI/BOOT` não existia.
- O template do instalador (`install.bash.tmpl`) cria o stub em `EFI/anymous`
  quando o `grub-install` não o escreve e copia-o para `EFI/BOOT`, antes do
  `update-grub`.
- Imagens do Waydroid removidas da ISO (`/var/lib/waydroid/images`, ~2,3 GB
  descomprimidos) através de `custom.exclude.list`. O pacote e as ferramentas
  continuam instalados; `sudo waydroid init` baixa as imagens na primeira
  utilização. O sistema instalado em disco mantém as suas imagens.
- Corrigida a verificação de `scripts/live` no initramfs: `grep -q` fechava o
  pipe e, com `pipefail`, o `lsinitramfs` recebia SIGPIPE; a build abortava
  com falso negativo mesmo com o `live-boot` presente.
- `os-release` e `usr/lib/os-release` com `HOME_URL`/`SUPPORT_URL` do
  repositório oficial `anymousdark/anymous-os`.
- Sistema instalado validado: `EFI/anymous/grub.cfg` e `EFI/BOOT/grub.cfg`
  presentes, `grub-script-check` sem erros, NVRAM `0000,0001`, boot estável.
- ISO 18.1-r3 gerada com `penguins-eggs`: 3.623.878.656 bytes (3,38 GiB),
  SHA-256 `cd2190f64b0c119ce9a3ce456bcd9e25635e32efb45c3053791c9f2862162f60`, publicada em 2 partes na release
  `v18.1-r3`.
- Validada em QEMU/KVM com `-no-reboot`: chegou ao sistema live sem panic e
  sem reinício; `EFI/BOOT/grub.cfg` e `scripts/live` presentes na ISO.

## 18.1 "Skoll Night" — 06/12/2026

- Botões de janela à direita no Qt, no GTK 3/4 e nos aplicativos do Cutefish.
- Correção dos apps Cutefish via `LD_PRELOAD`
  (`libcutefish-right.so`), substituindo apenas `WindowHeader::layout()`;
  sem recompilar o toolkit ou o Skia.
- Barra superior removida; dock sempre visível e menu de aplicativos pela
  tecla Super.
- Chromium removido da imagem; Helium 0.22.7.1 mantido como navegador padrão.
- `anymous-firstboot.service` ajustado com
  `ConditionKernelCommandLine=!boot=live` e `Before=display-manager.service`.
- `anymous-cleanup` corrigido para ler o `efibootmgr` com nome e dispositivo
  separados por TAB; entradas EFI reparadas.
- EFI final: apenas `Boot0000 Anymous` e `Boot0001 Anymous (fallback)`, ambos
  na ESP, ordem `0000,0001`. Entrada "Ubuntu" inválida removida.
- Menu GRUB limpo, apenas com Anymous.
- Versão 18.1 aplicada em `os-release`, `issue`, `issue.net`, `lsb-release`,
  `motd`, `generate-menus.sh`, unidade firstboot e comentários dos scripts.
- ISO reconstruída com `live-boot`, `live-config` e `live-tools`; a build
  anterior reiniciava no boot por falta desses pacotes no initramfs.
- Boot validado no QEMU/KVM até o `cutefish-dm`, com autologin do usuário
  `live`.
- ISO final: 4.359.979.008 bytes, SHA-256
  `727d4124be99912a3320f11fe59c22fd843c2075c22fa038193cbd752aa6f377`,
  publicada em 3 partes na release `v18.1`.

## 12.8 "Skoll Night" — 01/12/2026

- Barra superior do Cutefish removida por patch em
  `MenuBarWindow::updateGeometry()` (`0x5a0010`: `0x41` → `0xC3`); painel não
  desenha nem reserva espaço. Dock e botões à direita preservados.
- Waydroid 1.6.3 instalado (`repo.waydro.id`, trixie), com `lxc` e `iptables`.
  Imagens e dados migrados; UID/GID do usuário instalado mapeados. Serviço
  `waydroid-container.service` desabilitado no boot e iniciado sob demanda por
  `anymous-waydroid`.
- Novas ferramentas: hydra, john, hashcat, reaver, bully, pixiewps,
  hcxdumptool, hcxtools, cowpatty, mdk4, wifite, bettercap, ettercap-text-only,
  dsniff, nbtscan, whatweb, wafw00f, dirb, wfuzz, recon-ng, dnsrecon, dnsenum,
  fierce, foremost, sleuthkit, apktool, adb, fastboot, proxychains4, smbclient,
  gdb, netcat-openbsd, socat, tcpdump, tshark, hping3, python3-scapy, whois,
  bind9-dnsutils, ldnsutils, sslscan, testssl.sh, medusa, crunch, cewl, chntpw,
  fcrackzip, pdfcrack, python3-impacket, python3-pwntools e python3-yara.
- Instalador passa a usar `--bootloader-id=anymous`; `EFI/debian` removido.
  NVRAM mantida em `Boot0000 Ubuntu` + `Boot0001 Anymous`, ordem `0001,0000`.
- ISO reconstruída com `mksquashfs -processors 1`.

## 12.7 "Skoll Night"

- Barra superior em auto-hide com faixa de 16 px e `exclusive zone` 32 → 0
  (`0x5a0163`), para as janelas chegarem ao topo.
- Dock sempre visível; correção da entrada duplicada do keyfile e do
  `gtk-decoration-layout`, com botões à direita.
- `anymous-cleanup` remove entradas EFI extras sem apagar Ubuntu/Anymous.

## 12.6 "Skoll Night"

- Criação das pastas XDG ausentes (`Documents`, `Downloads`, `Music`, etc.).
- Preferências de cantos (`toggle-show-desktop`) e dock (`Direction=1`,
  `Visibility=2`, `IconSize=37`) propagadas para skel/live/instalado.
- Remoção do `LD_PRELOAD` legado `libwindowheader-right.so`.

## 12.5 "Skoll Night"

- `anymous-cleanup` deixa de apagar o autologin e passa a ser idempotente na
  NVRAM; parser de boot entries corrigido (`substr($1,5,4)`).

## 12.4 "Skoll Night"

- Correção do segfault em `DockLayoutManager::computeAutoHideState()`
  (`0x32687a`): check restaurado em `0x3265d2`, salto `0x326648` neutralizado.

## 12.3 "Skoll Night"

- Restauração das libs `libmalcontent-0.so.0` e `libmalcontent-ui-1.so.1`, que
  derrubavam a sessão para a tty2 após o autologin.
