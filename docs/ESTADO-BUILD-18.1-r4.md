# Anymous 18.1-r4 "Skoll Night" — estado de build

Revisão da 18.1 com a correção definitiva do loop “Reset System” da HP, menu do
GRUB mais longo e o módulo `loop` carregado no boot para o Waydroid.
Base **Debian 13.8 trixie + Cutefish**, ISO híbrida BIOS/UEFI para Ventoy.

> **REGRA DE VERSÃO:** toda alteração exige bump de versão. Versão atual:
> **18.1-r4**. Regras completas em `../REGRAS.md`.
> **Documento da revisão anterior:** `ESTADO-BUILD-18.1-r3.md`.

---

## 1. Identidade da versão

| Item | Valor |
|---|---|
| Nome | Anymous 18.1-r4 "Skoll Night" |
| Base | Debian 13.8 (trixie) + Cutefish (Wayland) |
| Kernel | 6.12.118+deb13-amd64 |
| Volume da ISO | `OA_LIVE` |
| Boot | BIOS legado + UEFI (El Torito) |
| Menu live | "Iniciar Anymous 18.1" e "Iniciar Anymous 18.1 - RAM mode" |
| Autologin | usuário `live` no `cutefish-dm` |

---

## 2. ISO final

| Item | Valor |
|---|---|
| Arquivo local | `/mnt/anymous-data/Anymous-18.1-r4-amd64.iso` |
| Tamanho | `3.897.638.912` bytes (3,63 GiB) |
| SHA-256 | `fd0a42a0b2c1cdea9e7dec876626bbab8259517b77e8cbdab05f5563d005b3b7` |
| Partes | `part-00` (1.992.294.400 bytes) e `part-01` (1.905.344.512 bytes) |

Hashes das partes em `../SHA256SUMS.parts`; hash da ISO em `../SHA256SUMS.iso`.

---

## 3. Correção do “modo recovery” / “Reset System”

### 3.1 Causa

Os stubs `EFI/anymous/grub.cfg` e `EFI/BOOT/grub.cfg` eram reescritos pelo
`anymous-cleanup` apenas com:

```text
search.fs_uuid <uuid> root
```

Quando a busca pelo UUID falhava (por exemplo, após reparar a ESP ou mudar o
dispositivo de boot), o GRUB ficava sem `root` e o firmware da HP exibia
`Reset System`, reiniciando antes do kernel. Em alguns arranques isso aparecia
como “modo recovery”. O `dmesg` começava em `0.000000` e não havia panic,
confirmando que a falha era anterior ao kernel.

### 3.2 Correção aplicada

O `anymous-cleanup` passou a escrever o fallback explícito:

```text
search.fs_uuid <uuid> root hd0,gpt1
set prefix=($root)'/boot/grub'
configfile $prefix/grub.cfg
```

Assim, se a busca por UUID falhar, o GRUB usa `hd0,gpt1` (a raiz btrfs em
`/dev/sda1`) em vez de abortar. A correção foi aplicada nas duas cópias:

- `/usr/local/sbin/anymous-cleanup` (sistema instalado);
- `overlay/usr/local/sbin/anymous-cleanup` (fonte da ISO).

### 3.3 Estado validado no sistema instalado

```text
BootCurrent: 0000
BootOrder: 0000,0001
Boot0000* Anymous           HD(2,...)/File(\EFI\anymous\shimx64.efi)
Boot0001* Anymous (fallback) HD(2,...)/File(\EFI\BOOT\BOOTX64.EFI)
```

- ESP (`/dev/sda2`, `B9F4-1FB9`) reparada com `fsck.vfat -a` e validada
  desmontada.
- `shimx64.efi` e `grubx64.efi` assinados e consistentes nos dois caminhos.
- `grub-script-check` passa sem erros.
- O arranque atual chega a `graphical.target`, sem unidades falhadas e sem
  entradas de recovery no `grub.cfg`.
- Backups: `/root/anymous-boot-backup-20261209-0905/` e
  `/root/anymous-esp-backup-20261209-0912.img`.

---

## 4. Menu do GRUB

`/etc/default/grub` passou a usar:

```text
GRUB_TIMEOUT=10
GRUB_TIMEOUT_STYLE=menu
```

O menu fica visível durante 10 segundos, permitindo escolher uma entrada
alternativa se o arranque padrão falhar. O `grub.cfg` foi regenerado e não
contém entradas de recovery/rescue.

---

## 5. Waydroid: módulo `loop`

Após reiniciar, o Waydroid falhava ao montar `system.img`:

```text
mount: failed to setup loop device for /var/lib/waydroid/images/system.img
```

O módulo `loop` não era carregado automaticamente. A correção foi criar
`/etc/modules-load.d/waydroid.conf` com:

```text
loop
```

No sistema atual, `modprobe loop` + reinício do container restauraram o
Waydroid (`Session: RUNNING`, `Container: RUNNING`), e o MB WhatsApp
(`com.whatsamb`) abriu normalmente.

---

## 6. MB WhatsApp

O MB WhatsApp 3.4.3 (base 2.26.42.74) está instalado no sistema em
`com.whatsamb`, via `libndk`. O APK não é incluído na ISO: as imagens do
Waydroid ficam fora da imagem para reduzir o tamanho, e o app é reinstalado
pelo usuário. O pareamento por QR como dispositivo complementar deve ser
refeito após cada reinício do Waydroid.

---

## 7. Build

```bash
sudo ./scripts/build-iso-eggs.sh
```

O script atualiza o initramfs, remove `/etc/anymous-firstboot-done`, roda
`eggs remaster --anonymous --path /home/eggs`, renomeia a imagem para
`Anymous-18.1-r4-amd64.iso` e grava `SHA256SUMS`.

---

## 8. Testes realizados

- Sistema instalado arranca em `graphical.target`; `systemctl --failed` vazio.
- Stubs com fallback `hd0,gpt1` presentes e legíveis pelo GRUB.
- ESP reparada e validada; NVRAM apenas com `Boot0000` e `Boot0001`.
- Waydroid inicia sessão e container; MB WhatsApp abre.
- Build da ISO r4 concluída; o ISO foi montado e verificado: menu GRUB com
  `set timeout=10`, `isolinux` com `TIMEOUT 100`, `scripts/live` no initrd,
  `anymous-cleanup` com `hd0,gpt1`, `waydroid.conf` com `loop`, nftables com
  `waydroid0`, Chromium ausente e sem `var/lib/waydroid/images`.

---

## 9. Observações

- O binário do compositor continua modificado de propósito; não reinstalar o
  pacote stock do Cutefish.
- A ISO é copiada para o Ventoy **como arquivo**, nunca com `dd`.
- `/etc/anymous-firstboot-done` é removido durante a build e recriado no
  sistema anfitrião depois, para não repetir o primeiro boot.
- As imagens do Waydroid continuam fora da ISO; `sudo waydroid init` baixa-as
  quando necessário.
