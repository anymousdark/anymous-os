# Regras do projeto Anymous

## Regra de versão (gravada em 29/11/2026, por pedido do usuário)

- **Toda alteração, por menor que seja, exige bump de versão.** Não ficar preso na 11.1.
- Após as correções de barra, dock, apps, login e NVRAM, a versão passou a ser **12.2**.
- Após a correção das libs `libmalcontent` que derrubavam a sessão e causavam tty2,
  a versão passou a ser **12.3** (ISO reconstruída e sincronizada na Ventoy).
- Após o segfault do compositor em `0x32687a` (queda na tty mesmo na 12.3), a versão
  passou a ser **12.4** (ISO reconstruída e sincronizada na Ventoy).
- Após o cleanup que apagava o autologin e recriava NVRAM duplicada, a versão
  passou a ser **12.5** (ISO reconstruída e sincronizada na Ventoy).
- Após as capturas de erro do usuário (pastas XDG ausentes), `LD_PRELOAD` legado
  e as preferências de canto/dock alteradas por ele, a versão passou a ser
  **12.6** (ISO reconstruída e sincronizada na Ventoy).
- Após as novas capturas do topo (barra ainda aparente, janela abaixo do topo) e
  dos botões de janela voltando à esquerda, a versão passou a ser
  **12.7** (ISO reconstruída e sincronizada na Ventoy).
- Após remover de vez a barra superior, migrar o Waydroid, instalar as novas
  ferramentas, corrigir o `bootloader-id` e mover projeto/sessões OpenCode, a
  versão passou a ser **12.8**.
- Após mover os botões dos apps Cutefish para a direita via `LD_PRELOAD`,
  remover o Chromium, manter o Helium, corrigir o EFI/GRUB e reconstruir a ISO
  com `live-boot`, a versão passou a ser **18.1**.
- Após corrigir o boot de fallback (stub `EFI/BOOT/grub.cfg` ausente), o falso
  negativo do `lsinitramfs` na build, remover as imagens do Waydroid da ISO
  (o pacote continua instalado; `waydroid init` baixa-as) e reconstruir a ISO,
  a versão passou a ser **18.1-r3** (release `v18.1-r3`).
- Após corrigir o loop “Reset System” da HP (stubs do GRUB com fallback
  `hd0,gpt1`), aumentar o menu para 10 segundos e carregar o módulo `loop` no
  boot para o Waydroid montar as imagens, a versão passou a ser **18.1-r4**
  (release `v18.1-r4`).
- Após incluir o instalador Anymous (base Cutefish Installer com branding e
  `--bootloader-id=anymous`), a app de transferência 1.0.2 e a correção do
  `trust-desktop.sh` no sistema live, a versão passou a ser **18.1-r5**.
- O codename da linha 18.x é **"Skoll Night"** (a pedido do usuário).
- Após criar a edição **mini** (sem ferramentas de hacking, com exclusões de
  bundles grandes e compressão zstd 19), a versão passou a ser **18.2-mini**.
- **Só lançar/distribuir uma nova ISO quando não houver mais alterações pendentes.**
- Quando uma nova rodada de mudanças começar, bump novamente (ex.: 12.8 → 12.9 / 13.1).

## Regras gerais que permanecem

- **GitHub:** publicação autorizada em 01/12/2026 e ampliada em 06/12/2026 para
  incluir a ISO 18.1 em partes na release `v18.1`. O Git guarda fonte, scripts,
  documentação e hashes; a ISO fica nos assets da release. Nunca subir
  `filesystem.squashfs`, rootfs, backups, `.deb` ou dados pessoais.
- ISO final sempre na Ventoy **como arquivo** (nunca `dd`), com volume `OA_LIVE`.
- README e hash sempre atualizados junto com a ISO final.
- Barra superior: **removida** (`MenuBarWindow::updateGeometry()` começa com
  `ret` em `0x5a0010`). Não reintroduzir auto-hide, faixa de revelação ou
  `exclusive zone`.
- Dock: sempre visível (`Dock/Visibility=0`), sem novos patches no compositor;
  `Dock/Direction=1`, `IconSize=37`, `GlassTint≈0.1633`.
- Botões de janela: `:minimize,maximize,close` (direita) em keyfile, GTK3, GTK4
  e nos apps Cutefish via `libcutefish-right.so`; nunca manter uma segunda
  entrada duplicada de `[org/gnome/desktop/wm/preferences]` com
  `close,minimize,maximize:`.
- ISO sempre com `live-boot`, `live-config` e `live-tools` no initramfs e no
  squashfs; sem `scripts/live` a ISO reinicia no boot.
- Navegador padrão: **Helium**. Chromium não faz parte da 18.1.
- Preservar as partições existentes; não reparticionar sem confirmação explícita.
- NVRAM da 18.1: apenas `Boot0000 Anymous` e `Boot0001 Anymous (fallback)`,
  ambos na ESP, `BootOrder: 0000,0001`. A entrada "Ubuntu" inválida foi removida.
  A limpeza lê o `efibootmgr` com nome e dispositivo separados por TAB.
- Ferramentas obrigatórias: zphisher, metasploit, nikto, rdpdump, NSA básicas e FDR 1.6.11 via `.deb`. Sem Ghidra.
- Waydroid: pacote 1.6.3, imagens/dados migrados e serviço **desabilitado no boot**.
  O utilizador arranca com `anymous-waydroid`; não ativar
  `waydroid-container.service` no `multi-user.target`.
- Instalador sempre com `--bootloader-id=anymous` e `KRILL_EFI_BOOTLOADER_ID=anymous`;
  não deixar `EFI/debian` no ESP.
- Sem usuários embutidos além de `live`/serviço; configurações em `skel`/rootfs.
- Não remover bibliotecas de runtime (ex.: `libmalcontent-0.so.0`, `libmalcontent-ui-1.so.1`),
  mesmo ao remover o controle parental.
- Memória 3,4 GiB: evitar QEMU/builds paralelos; `mksquashfs -processors 1`.
- Cada build nova de ISO: **publicar no GitHub** (release no `anymous-os`, partes
  abaixo de 2 GiB), **atualizar o Anymous Downloader** com os dados da nova
  edição e **compilar e publicar** os pacotes `.exe`/`.deb` no GitHub.
