# Anymous 18.1 "Skoll Night" — estado de build

> **Revisão atual:** 18.1-r4 — ver `ESTADO-BUILD-18.1-r4.md` para as correções
> de boot, o módulo `loop` e a ISO publicada.

Distro leve, privada e segura, baseada em **Debian 13.8 trixie + Cutefish**.
ISO híbrida BIOS/UEFI, pensada para Ventoy.

> **REGRA DE VERSÃO:** toda alteração exige bump de versão. Versão atual: **18.1**.
> Só lançar quando não houver mais mudanças pendentes. Regras completas em `../REGRAS.md`.
> **Documento histórico da 12.8:** `ESTADO-BUILD.md`.

---

## 1. Identidade da versão

| Item | Valor |
|---|---|
| Nome | Anymous 18.1 "Skoll Night" |
| Base | Debian 13.8 (trixie) + Cutefish (Wayland) |
| Kernel | 6.12.118+deb13-amd64 |
| Volume da ISO | `OA_LIVE` |
| Boot | BIOS legado + UEFI (El Torito) |
| Menu live | "Iniciar Anymous 18.1" e "Iniciar Anymous 18.1 - RAM mode" |
| Autologin | usuário `live` no `cutefish-dm` |

Arquivos de identidade atualizados: `/etc/os-release`, `/etc/issue`,
`/etc/issue.net`, `/etc/lsb-release`, `/etc/motd`, comentários dos scripts e
nome da unidade de primeiro boot.

---

## 2. ISO final

| Item | Valor |
|---|---|
| Arquivo local | `/home/eggs/Anymous-18.1-amd64.iso` |
| Tamanho | `4.359.979.008` bytes (4,06 GiB) |
| SHA-256 | `727d4124be99912a3320f11fe59c22fd843c2075c22fa038193cbd752aa6f377` |
| Partes | `part-00`, `part-01` e `part-02` (1,4 GiB cada) |

Hashes das partes em `../SHA256SUMS.parts`; hash da ISO em `../SHA256SUMS`.

---

## 3. Correções da 18.1

### 3.1 Loop de reinício no boot (causa raiz)

A primeira ISO 18.1 foi gerada sem os pacotes `live-boot`, `live-config` e
`live-tools`. O initramfs não continha `scripts/live`, então o kernel não
encontrava o sistema live e reiniciava.

Correção:

```bash
apt-get install -y live-boot live-boot-initramfs-tools live-config live-tools
update-initramfs -u -k all
```

Verificação obrigatória antes de gerar a ISO (sem `grep -q`: com `pipefail` o
fecho do pipe faz o `lsinitramfs` receber SIGPIPE e a verificação falha com
falso negativo — corrigido na 18.1-r2 e mantido na 18.1-r3):

```bash
lsinitramfs /boot/initrd.img-$(uname -r) | grep -x scripts/live >/dev/null
```

A ISO foi testada no QEMU/KVM com `boot=live components console=ttyS0` e
chegou ao `cutefish-dm` e ao prompt `anymous login`, sem panic e sem reinício.

### 3.2 Botões de janela à direita

- GTK 3/4: `gtk-decoration-layout=:minimize,maximize,close` em
  `/etc/skel` e nas casas existentes.
- GLib: chave em `[org/gnome/desktop/wm/preferences]` com barras no keyfile
  (com pontos o GTK ignora e volta ao padrão).
- Qt: já estava correto.
- Apps Cutefish: `libcutefish-right.so` via `/etc/ld.so.preload`, substituindo
  apenas `WindowHeader::layout()`.

A biblioteca é exposta por alias de assembléia, sem vtable/typeinfo próprios,
para não deixar símbolos pendentes e permitir pré-carregamento global seguro.

Ordem final dos botões: **minimizar, maximizar, fechar**.

### 3.3 Barra superior e dock

- Barra superior removida pelo patch em `MenuBarWindow::updateGeometry()`
  (`ret` em `0x5a0010`).
- Dock sempre visível (`Direction=1`, `Visibility=0`).
- Cantos superiores configurados para mostrar a área de trabalho.

### 3.4 Chromium e Helium

- Chromium removido da imagem.
- Helium 0.22.7.1 mantido como navegador padrão (`x-scheme-handler/http` e
  `https`).

### 3.5 EFI e GRUB

Estado final verificado com `efibootmgr -v`:

```text
BootCurrent: 0000
BootOrder: 0000,0001
Boot0000* Anymous          HD(2,...,0x4a81800,0xee000)/File(\EFI\anymous\shimx64.efi)
Boot0001* Anymous (fallback) HD(2,...,0x4a81800,0xee000)/File(\EFI\BOOT\BOOTX64.EFI)
```

- As duas entradas apontam para a ESP (partição 2).
- A entrada "Ubuntu" inválida foi removida.
- O menu GRUB tem apenas Anymous.
- `anymous-cleanup` foi corrigido para separar nome e dispositivo por TAB na
  leitura do `efibootmgr`.

### 3.6 Primeiro boot

`/etc/systemd/system/anymous-firstboot.service`:

```ini
ConditionPathExists=!/etc/anymous-firstboot-done
ConditionKernelCommandLine=!boot=live
After=local-fs.target
Before=display-manager.service
```

O `anymous-postinstall` repara EFI/GRUB, remove restos do live, reaplica o
layout nas casas e garante o `LD_PRELOAD`. O arquivo
`/etc/anymous-firstboot-done` foi removido antes da build.

---

## 4. Build

```bash
sudo ./scripts/build-iso-eggs.sh
```

O script garante o `live-boot`, regenera o initramfs, remove o estado de
primeiro boot, roda:

```bash
eggs remaster --anonymous --path /home/eggs
```

e renomeia a imagem para `Anymous-18.1-amd64.iso`.

O método manual antigo (`mksquashfs` + `xorriso`) continua em
`scripts/build-iso.sh` para quem tem `~/anymous-root` e `~/isobuild`.

---

## 5. Testes realizados

- Boot do ISO no QEMU/KVM (2 GB RAM, 2 vCPUs): chegou ao `cutefish-dm` e ao
  prompt `anymous login`, com autologin de `live`.
- Verificação do ISO montado: `os-release` 18.1, `live-boot` no initramfs e no
  squashfs, Chromium ausente, Helium presente, correção Cutefish presente,
  keyfile GTK no skel, menu sem "Ubuntu".
- Cópia para o cartão Ventoy como arquivo, com `sha256sum -c` no destino.
- `fsck.exfat` do cartão: `clean`.

---

## 6. Observações

- Não há swap real (apenas zram); **hibernação verdadeira não funciona**.
- O binário do compositor é modificado de propósito. Não reinstale o pacote
  stock do Cutefish por cima.
- O toolkit instalado é o commit `111537f`; a biblioteca de correção depende
  desse ABI.
- Debug opcional da correção: `ANYMOUS_RIGHT_DEBUG=1`.
- Evite `pkill -f <nome>`; use `pkill -x cutefish-calcul` (nomes truncados).
- A build usa 4 CPUs e ~3,7 GB de RAM; evite QEMU/builds paralelos.
- A ISO 18.1 publicada ainda contém `HOME_URL`/`SUPPORT_URL` apontando para o
  endereço antigo (`aycher/anymous`). O overlay já foi corrigido para
  `anymousdark/anymous-os` nas próximas builds; isso não afeta o boot nem o
  funcionamento do sistema.
