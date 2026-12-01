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
- **Só lançar/distribuir uma nova ISO quando não houver mais alterações pendentes.**
- Quando uma nova rodada de mudanças começar, bump novamente (ex.: 12.8 → 12.9 / 13.1).

## Regras gerais que permanecem

- **GitHub:** publicação autorizada em 01/12/2026, mas **somente fonte, scripts e
  documentação**. Nunca subir ISO, `filesystem.squashfs`, rootfs, backups, `.deb`
  ou dados pessoais. Não publicar sem nova autorização explícita.
- ISO final sempre na Ventoy **como arquivo** (nunca `dd`), com volume `OA_LIVE`.
- README e hash sempre atualizados junto com a ISO final.
- Barra superior: **removida** (`MenuBarWindow::updateGeometry()` começa com
  `ret` em `0x5a0010`). Não reintroduzir auto-hide, faixa de revelação ou
  `exclusive zone`.
- Dock: sempre visível (`Dock/Visibility=0`), sem novos patches no compositor;
  `Dock/Direction=1`, `IconSize=37`, `GlassTint≈0.1633`.
- Botões de janela: `:minimize,maximize,close` (direita) em keyfile, GTK3, GTK4 e
  dconf; nunca manter uma segunda entrada duplicada de
  `[org/gnome/desktop/wm/preferences]` com `close,minimize,maximize:`.
- Preservar `/dev/sda1` (Ubuntu), `/dev/sda2` (Anymous, label `Cutefish`) e `/dev/sda3` (EFI).
- NVRAM apenas `Boot0000 Ubuntu` e `Boot0001 Anymous`, `BootOrder: 0001,0000`.
  Limpeza usa `awk '... {print substr($1,5,4)}'` — nunca `$2` (campo vazio) nem
  `sub(/^Boot/,"")` (deixava o `*` em `0000*`). A limpeza remove só entradas extras,
  preservando `Boot0000 Ubuntu`/`Boot0001 Anymous`.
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
