# Anymous 12.8 "Skoll Night" — estado de build (histórico)

> **Documento histórico da 12.8.** O estado atual da 18.1 está em
> [`ESTADO-BUILD-18.1.md`](ESTADO-BUILD-18.1.md). As regras de publicação
> foram atualizadas em `../REGRAS.md`.

Distro leve, privada e segura, baseada em **Debian 13 trixie + Cutefish**.
ISO híbrida BIOS/UEFI, pensada para Ventoy.

> **REGRA PRINCIPAL:** publicação no GitHub autorizada em 01/12/2026; publicar
> apenas fonte, scripts e documentação — nunca ISO, squashfs, rootfs ou dados pessoais.
> **REGRA DE VERSÃO (gravada):** toda alteração exige bump de versão.
> Versão atual: **12.8**. Só lançar quando não houver mais mudanças pendentes.
> Regras completas em `../REGRAS.md`.

---

## 1. Onde está cada coisa

| Item | Caminho |
|---|---|
| Rootfs principal | `~/anymous-root` |
| Árvore da ISO | `~/isobuild` |
| ISO final | `~/Anymous-ISO/Anymous-12.8-amd64.iso` |
| Pen Ventoy | `/run/media/$USER/VENTOY` |
| ISO na pen | `/run/media/$USER/VENTOY/Anymous-12.8-amd64.iso` |
| ISO do Windows (preservada) | `/run/media/$USER/VENTOY/Win10_22H2_BrazilianPortuguese_x64v1.iso` |
| MBR híbrido | `~/isohdpfx.bin` |
| Backups antigos | `~/Anymous-ISO/backups/` |

ISOs 12.6, 12.5, 12.4, 12.3, 12.2, 12.1, 11.1, 10.1, 9.1 e 7.1 foram substituídas/removidas do HD e da pen.
O compositor 12.3 (que crashava) ficou em
`~/Anymous-ISO/backups/cutefish-compositor.12.3`.

---

## 2. ISO final 12.8

- Arquivo: `~/Anymous-ISO/Anymous-12.8-amd64.iso`
- Volume: `OA_LIVE` (**não mudar** — o boot live depende dele)
- SHA256 (HD e pen, idênticos): `1a9ee16d5865103f195c3aaa9275c87f9890d6e18a27fb323ef38bd29d751d94`
- Boot BIOS: `isolinux/isolinux.bin` + `isolinux/boot.cat`
- Boot UEFI: `EFI/BOOT/efi.img`
- `.disk/info`: `Anymous 12.8 "Skoll Night" - amd64`
- GRUB e isolinux mostram `Anymous 12.8`.
- Identidade 12.8 aplicada em `os-release` (`/etc` e `/usr/lib`), `lsb-release`,
  `issue`, `issue.net`, `motd`, scripts `anymous-*`, `anymous-firstboot.service`
  e `generate-menus.sh`.
- Copiada para a Ventoy **como arquivo** (nunca com `dd`) e hash conferido no pendrive.

### Correção 12.8 (barra superior removida, Waydroid e ferramentas)

- **Barra superior removida de vez.** Patch binário em
  `MenuBarWindow::updateGeometry()` (`0x5a0010`: `41 55 41 54…` → `c3`, `ret`).
  A função retorna antes de calcular tamanho; `ShellWindow::show()` sai por
  `m_size.isEmpty()` e o painel não é desenhado nem reserva espaço. O patch de
  12.7 em `0x5a0163` continua no binário, mas fica inalcançável.
  Compositor 12.8 (rootfs e instalado):
  `00066176df263d3ff062a89b99400b54c5785eed836707b6bb35a60f34a5974b`.
- **Waydroid 1.6.3** instalado a partir de `repo.waydro.id` (trixie), com `lxc`
  e `iptables`. Imagens em `/usr/share/waydroid-extra/images`; dados de
  `/var/lib/waydroid` e `~/.local/share/waydroid` migrados do host e mapeados
  para o UID/GID do usuário instalado; `~/waydroid_script` copiado. O serviço
  `waydroid-container.service` fica **disabled no boot**; D-Bus/atalho
  arrancam sob demanda. Lançador `/usr/local/bin/anymous-waydroid` e
  `anymous-waydroid.desktop`, com entrada no launchpad.
- **Ferramentas de hacking adicionais:** hydra, john, hashcat, reaver, bully,
  pixiewps, hcxdumptool, hcxtools, cowpatty, mdk4, wifite, bettercap,
  ettercap-text-only, dsniff, nbtscan, whatweb, wafw00f, dirb, wfuzz,
  recon-ng, dnsrecon, dnsenum, fierce, foremost, sleuthkit, apktool, adb,
  fastboot, proxychains4, smbclient, gdb, netcat-openbsd, socat, tcpdump,
  tshark, hping3, python3-scapy, whois, bind9-dnsutils, ldnsutils, sslscan,
  testssl.sh, medusa, crunch, cewl, chntpw, fcrackzip, pdfcrack,
  python3-impacket, python3-pwntools e python3-yara.
- **Instalador:** `grub-install --bootloader-id=anymous` e
  `KRILL_EFI_BOOTLOADER_ID=anymous`; `EFI/debian` removido do ESP. A NVRAM
  continua apenas com `Boot0000 Ubuntu` e `Boot0001 Anymous`,
  `BootOrder: 0001,0000`.
- Backup pré-12.8 e backup do compositor em `backups/`.

### Correção 12.7 (topo da janela, auto-hide e botões à direita)

As novas capturas em `/home/anymous/Pictures/Screenshots` confirmaram dois pontos:

1. A barra superior aparecia porque o ponteiro estava na faixa de revelação (ou
   no menu do app), e a janela começava abaixo do topo porque a barra ainda
   reservava 32 px de `exclusive zone` no topo mesmo quando oculta.
2. Os botões das janelas voltaram para a esquerda porque havia uma **segunda**
   entrada `[org/gnome/desktop/wm/preferences]` no final do keyfile do usuário,
   com `button-layout='close,minimize,maximize:'`, sobrescrevendo a entrada
   correta `:minimize,maximize,close`. O `gtk-3.0/settings.ini` do usuário
   instalado também tinha `gtk-decoration-layout="close,minimize,maximize:"`.

A 12.7 corrige:

- `MenuBarWindow::updateGeometry()`: a `exclusive zone` do topo passa de 32 para
  0 (`0x5a0163`: `ba 20 00 00 00` → `31 d2 90 90 90`). A barra continua em
  auto-hide com faixa de 16 px, mas não empurra mais as janelas: elas chegam ao
  topo do ecrã. O restante do patch do compositor (incluindo `0x3265d2`,
  restaurado na 12.4, e os NOPs `0x3265f0`/`0x326648`) foi preservado.
- `Dock/Visibility=0` em `skel`, `live` e no usuário instalado: dock sempre
  visível (sem novos patches no compositor).
- Removida a entrada duplicada do keyfile e corrigido o
  `gtk-decoration-layout` do GTK3 no home instalado. GTK3/GTK4 do sistema e
  `/etc/dconf` já estavam com `:minimize,maximize,close`.
- `anymous-cleanup` endurecido: se aparecerem entradas EFI extras (ex. `debian`
  duplicadas), ele remove só as indesejadas, preserva `Boot0000 Ubuntu` e
  `Boot0001 Anymous` e rehear `BootOrder: 0001,0000`. Testado com uma entrada
  falsa: removida e ordem restaurada; com o estado correto, é no-op.
- Sistema instalado atualizado no ato (compositor, keyfile, GTK3, dock, cleanup
  e versão), além da ISO.

O compositor 12.7 tem SHA
`34d174a242ddc161ec062a6b86259653227b1d5312073fe70bb13efc170e8633`
(live e instalado), validado com `ldd` dentro do chroot e execução de
`cutefish-compositor 1.0`.

### Correção 12.6 (capturas do usuário: pastas XDG, cantos e configs)

As capturas em `/home/anymous/Pictures/Screenshots` mostravam o erro do
Arquivos/Nautilus:

> Não foi possível localizar "/home/anymous/Documents"
> Não foi possível localizar "/home/anymous/Music"

O `user-dirs.dirs` apontava para essas pastas, mas o home só tinha `Desktop` e
`Pictures`. A 12.6 cria `Documents`, `Downloads`, `Music`, `Pictures/Screenshots`,
`Videos`, `Templates` e `Public` em `/etc/skel`, no home do `live` e no
`/home/anymous` instalado, com os donos corretos.

As preferências que o usuário alterou no sistema instalado foram copiadas para
`skel`/`live` e para a nova ISO:

- `compositor.conf [HotCorners]`: `TopLeft=toggle-show-desktop`,
  `TopRight=toggle-show-desktop` (antes `toggle-overview`).
- `shell.conf [Dock]`: `Direction=1`, `Visibility=2`, `IconSize=37`,
  `GlassTint≈0.1633`, `MenuBar/OnlyRight=false`.
- `glib-2.0/settings/keyfile`: entrada `close,minimize,maximize:` preservada.

Também foi removido o `LD_PRELOAD` legado de
`/usr/local/lib/libwindowheader-right.so` em `cutefish-wayland-session` (ele
causava `ld.so: object ... cannot open shared object file` por depender de
`libcutefish-toolkit.so.1`, ausente). O compositor não foi tocado: continua com
o SHA `4900412928269c0590747432cfe6de76b...` da 12.4/12.5.

O parser de boot entries do `anymous-cleanup` também foi corrigido: ele usava
`$1` com `sub(/^Boot/,"")`, deixando o `*` em `0000*` e não conseguindo apagar
entradas duplicadas. Agora usa `substr($1,5,4)`. A NVRAM foi restaurada para
apenas `Boot0000 Ubuntu` + `Boot0001 Anymous`, `BootOrder: 0001,0000`, e o
cleanup foi testado como no-op.

O boot `b980c08e...` (29/11 23:54 → 30/11 09:38) da 12.5 **não** teve segfault
do compositor; o `0x32687a` aparece só no boot anterior, ainda 12.4.

### Correção 12.5 (autologin e NVRAM duplicada)

O serviço `anymous-cleanup.service` rodava em todo boot e fazia duas coisas erradas:

1. `rm -f /etc/cutefish-dm.conf` — apagava o autologin do usuário real.
2. Chamava `efibootmgr -c` sem verificar o estado atual — criava uma entrada
   `Anymous` nova a cada boot (`Boot0004`, `Boot0005`, …) e a limpeza de
   entradas `debian` usava `{4}` em `awk` sem `-E`, não removendo as duplicatas.

A 12.5 corrige `/usr/local/sbin/anymous-cleanup`:

- **nunca** remove `/etc/cutefish-dm.conf`;
- se a NVRAM já estiver exatamente `Boot0000 Ubuntu` + `Boot0001 Anymous` e
  `BootOrder: 0001,0000`, sai sem tocar em nada (testado: execução é no-op);
- só reconstrói as entradas se o estado estiver errado, usando regex sem
  intervalo `{4}` e recriando Ubuntu primeiro, Anymous depois.
- `/etc/cutefish-dm.conf` do instalado foi restaurado com `User=anymous` e `Relogin=true`.

### Correção 12.4 (segfault do compositor — queda na tty)

A 12.3 corrigiu as libs do Flatpak, mas o boot continuava caindo. O journal do
boot falho mostrou, duas vezes seguidas:

`cutefish-compos[1120]: segfault at 20 ip ... error 4 in cutefish-compositor[32687a,...]`

O endereço `0x32687a` fica em `DockLayoutManager::computeAutoHideState()`, no
deref de `fullscreenWindowFor(output)->rootSurface()->fullscreenBarsHeight()`.
O NOP aplicado em `0x3265f0` (para liberar o reveal de 16 px no topo) removia o
check que garantia `fullscreen != nullptr`. Sem esse check, o bloco em `0x32685c`
era alcançado com ponteiro nulo e o compositor morria logo após o autologin.

A 12.4 mantém o reveal de 16 px, restaura o check em `0x3265d2` e neutraliza
somente o salto `0x326648` (`jne 32685c` → NOP). Nenhum outro caminho chega mais
ao bloco inseguro. Binário validado com `ldd` (sem libs faltando) e
`cutefish-compositor 1.0` tanto no rootfs quanto no sistema instalado.

### Correção 12.3 (mantida — causa do tty2/autenticação falha)

A 12.2 removia arquivos `malcontent` em excesso e acabava apagando também
`libmalcontent-0.so.0` e `libmalcontent-ui-1.so.1`. O log do boot mostrava:

`flatpak: error while loading shared libraries: libmalcontent-0.so.0: cannot open shared object file`

Isso derrubava a sessão logo após o autologin: o DM voltava ao greeter e o sistema
caía no tty2. A 12.3 restaura **somente as bibliotecas de runtime** (`0.13.0-2+deb13u1`)
no rootfs e no sistema instalado. O controle parental `org.freedesktop.MalcontentControl`
continua removido; as libs necessárias para Flatpak/shell voltaram.

O live continua com autologin no usuário `live` (que existe na ISO). No sistema
instalado, o autologin é gerado dinamicamente para o usuário real criado na instalação.

---

## 3. Estado real do desktop (12.8)

- **Compositor:** validado no código oficial `cutefishos/cutefish-compositor@ee710a6`.
  - SHA256 (live e instalado): `00066176df263d3ff062a89b99400b54c5785eed836707b6bb35a60f34a5974b`
  - **12.8:** `MenuBarWindow::updateGeometry()` em `0x5a0010` começa com `ret`
    (`0x41` → `0xc3`); o painel não tem tamanho, não aparece e não reserva espaço.
  - `computeVisibility()`: `0x3263d1` `15` → `1e` — `WindowRole::Panel` entra em
    auto-hide; a dock segue `Dock/Visibility` do `shell.conf`.
  - `computeAutoHideState()`: `0x3265f0` permanece NOP. `0x3265d2` restaurado ao
    original; `0x326648` NOP (sem o deref inseguro de `rootSurface()`).
  - Faixa de revelação do topo ampliada de 5 px para 16 px (`0x325354`, `0x325360`,
    `0x325391`, `0x32539f`), agora sem efeito prático porque a barra não existe.
  - `0x5a0163` (exclusive zone 32 → 0, da 12.7) permanece, mas fica inalcançável.
  - `onlyRight()` original restaurado; `MenuBar/OnlyRight=false`.
- **Barra superior:** removida (sem auto-hide e sem faixa de revelação).
- **Dock:** `Dock/Visibility=0` (sempre visível), `Direction=1`, `IconSize=37`,
  `MagnifiedIconSize=64`, `GlassTint≈0.1633`; `Pinned` inalterado.
- **Área de trabalho:** `Count=4`, `Active=0` em `compositor.conf` (live/skel).
- **Botões de janela:** `:minimize,maximize,close` (direita) em keyfile, GTK3, GTK4
  e `/etc/dconf/db/local.d/00-anymous`, sem entrada duplicada.
- **Waydroid:** 1.6.3, sob demanda; serviço desativado no boot.
- **Tema:** MacTahoe-Dark / MacTahoe-dark / MacTahoe-cursors.
- **Wallpaper:** `/usr/share/backgrounds/anymous/wallpaper-anymous.png`.
- **Plymouth:** tema Kali (dragão branco com azul).

---

## 4. Sistema instalado / login / GRUB

- `anymous-postinstall` remove o usuário `live` e a conta de serviço `postgres`
  (`userdel`, grupo, `/home/postgres`); só o usuário criado na instalação permanece.
- `cutefish-dm.conf` usa `User=<usuário criado>` + `Relogin=true`; GDM com
  `AutomaticLoginEnable=false` e `Include=<usuário>` — login direto no usuário real.
  O cleanup da 12.5 não apaga mais esse arquivo.
- Instalador removido do sistema instalado (`.desktop`, binário e script
  `/usr/local/bin/anymous-install`).
- Instalador usa `--bootloader-id=anymous` (`KRILL_EFI_BOOTLOADER_ID=anymous`
  no wrapper e no template Debian do penguins-eggs); `EFI/debian` foi removido.
- `os-prober`/instalador mostram `Anymous` em vez do label de partição `Cutefish`.
- GRUB: entradas `Anymous` e `Ubuntu`; `GRUB_DISABLE_OS_PROBER=true`.
- NVRAM: apenas `Boot0000 Ubuntu` e `Boot0001 Anymous`, `BootOrder: 0001,0000`.
  O firstboot remove entradas duplicadas (`debian`, etc.). O parser que lista os
  boot entries foi corrigido na 12.3 (`$2` estava vazio; agora usa `substr($1,5,4)`),
  e o cleanup da 12.5 é idempotente. Na 12.7 ele também remove entradas extras sem
  apagar as duas desejadas.
- Partições preservadas: `/dev/sda1` Ubuntu (btrfs), `/dev/sda2` Anymous (ext4,
  label `Cutefish`), `/dev/sda3` EFI.

---

## 5. Apps removidos / preservados

- Removidos só o que é GNOME residual: `cutefish-calendar`, `cutefish-clock`,
  `org.freedesktop.MalcontentControl` (controle parental — **não as libs de runtime**),
  `gnome-control-center`, `gnome-tweaks`, `gnome-software`, `gnome-calendar`.
- Removidos do autostart: GNOME SettingsDaemon, Evolution alarm, GNOME Software,
  gnome-keyring, calendário/lembretes e oráculos (`orca`, `geoclue`, `localsearch`).
- `order` de `live`/`skel` restaurado; `Pinned` da dock permanece como estava.
- Restaurados: `cutefish-terminal`, `cutefish-settings`, `cutefish-system-monitor`,
  `cutefish-text-editor`, `cutefish-disk-utility`, `cutefish-video-player`,
  `cutefish-screenshot` (`.desktop` oficiais do GitHub Cutefish).
- Preservados: `org.gnome.Nautilus` e `cutefish-calculator`.
- Purga anterior mantida: `opencode`, `mpv`, `imagemagick`, `baobab`, `loupe`,
  `tecla`, `zenity`, `yelp`, `xdg-desktop-portal-gnome`.
- Instalador visível no live; removido no sistema instalado.

---

## 6. Ferramentas incluídas

- `zphisher`, `metasploit`, `nikto`, `rdpdump` (alias do Impacket),
  `nsa-tools` (DCP, MADCert, enigma-simulator, XORSATFilter).
- **12.8 — pacote ofensivo/forense:** nmap, masscan, sqlmap, aircrack-ng,
  macchanger, gobuster, ffuf, binwalk, yara, tor, torbrowser-launcher,
  hydra, john, hashcat, reaver, bully, pixiewps, hcxdumptool, hcxtools,
  cowpatty, mdk4, wifite, bettercap, ettercap-text-only, dsniff, nbtscan,
  whatweb, wafw00f, dirb, wfuzz, recon-ng, dnsrecon, dnsenum, fierce,
  foremost, sleuthkit, apktool, adb, fastboot, proxychains4, smbclient, gdb,
  netcat-openbsd, socat, tcpdump, tshark, hping3, python3-scapy, whois,
  bind9-dnsutils, ldnsutils, sslscan, testssl.sh, medusa, crunch, cewl,
  chntpw, fcrackzip, pdfcrack, python3-impacket, python3-pwntools,
  python3-yara.
- **Waydroid 1.6.3** + `lxc` + `iptables`, com imagens e dados migrados;
  o serviço não arranca no boot.
- **FDR SYSTEM 1.6.11 via pacote `.deb` oficial** (`fdr-system_1.6.11_amd64.deb`).
  - Instalado em `/opt/fdr-system`, symlink `/usr/bin/fdr-system`.
  - `.desktop` com `Exec=/opt/fdr-system/FDR-SYSTEM`.
  - AppImage e wrapper antigos foram removidos.
  - **`DOTNET_GCHeapHardLimit` não deve ser reintroduzido.**

---

## 7. Build

```bash
sudo mksquashfs ~/anymous-root \
  ~/isobuild/live/filesystem.squashfs \
  -comp zstd -Xcompression-level 3 -b 1048576 -no-tailends -noappend -processors 1

/usr/bin/xorriso -as mkisofs -r -J -l -iso-level 3 -full-iso9660-filenames -V OA_LIVE \
  -isohybrid-mbr ~/isohdpfx.bin \
  -b isolinux/isolinux.bin -c isolinux/boot.cat -no-emul-boot -boot-load-size 4 -boot-info-table \
  -eltorito-alt-boot -e EFI/BOOT/efi.img -no-emul-boot -boot-load-size 24576 -isohybrid-gpt-basdat \
  -o ~/Anymous-ISO/Anymous-12.8-amd64.iso ~/isobuild
```

O script `scripts/build-iso.sh` automatiza limpeza de cache, squashfs e ISO.
Antes do build, remover `.deb` e listas do APT do rootfs (feito na 12.8: ~353 MB).

Memória disponível é ~3,4 GiB: usar `-processors 1` e evitar builds/QEMU paralelos.
