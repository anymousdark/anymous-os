# Anymous 18.1-r3 "Skoll Night" — estado de build

Revisão da 18.1 com a correção do reinício na entrada de fallback da UEFI.
Base **Debian 13.8 trixie + Cutefish**, ISO híbrida BIOS/UEFI para Ventoy.

> **REGRA DE VERSÃO:** toda alteração exige bump de versão. Versão atual:
> **18.1-r3**. Regras completas em `../REGRAS.md`.
> **Documento da revisão anterior:** `ESTADO-BUILD-18.1.md`.

---

## 1. Identidade da versão

| Item | Valor |
|---|---|
| Nome | Anymous 18.1-r3 "Skoll Night" |
| Base | Debian 13.8 (trixie) + Cutefish (Wayland) |
| Kernel | 6.12.118+deb13-amd64 |
| Volume da ISO | `OA_LIVE` |
| Boot | BIOS legado + UEFI (El Torito) |
| Menu live | "Iniciar Anymous 18.1" e "Iniciar Anymous 18.1 - RAM mode" |
| Autologin | usuário `live` no `cutefish-dm` |

`os-release` e `usr/lib/os-release` usam `HOME_URL` e `SUPPORT_URL` do
repositório oficial `anymousdark/anymous-os`.

---

## 2. ISO final

| Item | Valor |
|---|---|
| Arquivo local | `/home/eggs/Anymous-18.1-r3-amd64.iso` |
| Tamanho | `3.623.878.656` bytes (3,38 GiB) |
| SHA-256 | `cd2190f64b0c119ce9a3ce456bcd9e25635e32efb45c3053791c9f2862162f60` |
| Partes | `part-00` (1.992.294.400 bytes) e `part-01` (1.631.584.256 bytes) |

Hashes das partes em `../SHA256SUMS.parts`; hash da ISO em `../SHA256SUMS.iso`.

---

## 3. Correção do reset de fallback

### 3.1 Causa

A ESP instalada tinha `EFI/anymous/grub.cfg`, mas **não** tinha
`EFI/BOOT/grub.cfg`. Quando o firmware usava a entrada de fallback
(`Boot0001` → `\EFI\BOOT\BOOTX64.EFI`), o GRUB não encontrava configuração,
o HP mostrava `Reset System` e reiniciava antes do kernel.

O `dmesg` começava em `0.000000` e não havia panic; o reset era anterior ao
kernel, o que confirma a falha no carregamento EFI/GRUB.

### 3.2 Correção aplicada

`/usr/local/sbin/anymous-cleanup` agora:

- obtém o UUID real da raiz com `findmnt -no UUID /` (fallback para
  `/etc/fstab`);
- escreve o stub de forma atómica (`mktemp` + `mv`) em `EFI/anymous/grub.cfg`;
- se `EFI/BOOT/BOOTX64.EFI` existir, escreve também
  `EFI/BOOT/grub.cfg` com o mesmo conteúdo.

O template do instalador
(`overlay/etc/penguins-eggs.d/brain.d/modules/debian/install.bash.tmpl`)
também cria o stub em `EFI/anymous` quando o `grub-install` não o escreve e
copia-o para `EFI/BOOT` antes do `update-grub`.

### 3.3 Estado validado no sistema instalado

```text
BootCurrent: 0000
BootOrder: 0000,0001
Boot0000* Anymous           HD(2,...)/File(\EFI\anymous\shimx64.efi)
Boot0001* Anymous (fallback) HD(2,...)/File(\EFI\BOOT\BOOTX64.EFI)
```

Os dois ficheiros têm o UUID `71d48f69-d3db-4f95-9c34-ac90201415cb`:

```text
/boot/efi/EFI/anymous/grub.cfg
/boot/efi/EFI/BOOT/grub.cfg
```

`grub-script-check` passa sem erros. Backups em
`/root/anymous-efi-*.tar.gz`.

---

## 4. Correção da build

O `build-iso-eggs.sh` abortava com "o initramfs não contém scripts/live"
mesmo com o `live-boot` instalado. A causa era a combinação de `pipefail` com
`lsinitramfs | grep -q`: o `grep -q` fecha o pipe ao encontrar a linha e o
`lsinitramfs` recebe SIGPIPE, devolvendo erro.

A verificação passou a ser:

```bash
lsinitramfs "/boot/initrd.img-$(uname -r)" | grep -x "scripts/live" >/dev/null
```

---

## 5. Build

```bash
sudo ./scripts/build-iso-eggs.sh
```

O script atualiza o initramfs, remove `/etc/anymous-firstboot-done`, roda
`eggs remaster --anonymous --path /home/eggs`, renomeia a imagem para
`Anymous-18.1-r3-amd64.iso` e grava `SHA256SUMS`.

---

## 6. Testes realizados

- Boot do ISO em QEMU/KVM (2 GB RAM, 2 vCPUs) com `-no-reboot`, kernel e
  initrd do ISO e `console=ttyS0`: chegou a `anymous login` e a
  `cutefish-dm.service` sem panic e sem reinício (validado na 18.1-r2; a
  18.1-r3 mantém a mesma pilha de boot e foi validada estruturalmente).
- ISO montada: `EFI/BOOT/grub.cfg` presente (procura o volume `OA_LIVE`),
  `scripts/live` no initrd, `anymous-cleanup` corrigido no squashfs
  (SHA-256 igual ao instalado), Chromium ausente e sem
  `/var/lib/waydroid/images`.
- `os-release` no squashfs aponta para `anymousdark/anymous-os`.
- Duas partes geradas com 1900 MiB, hashes conferidos e junção com o
  SHA-256 esperado.
- Sistema instalado: stubs presentes, NVRAM sem entradas de outros sistemas,
  boot estável desde 08:57.

---

## 7. Observações

- O binário do compositor continua modificado de propósito; não reinstalar o
  pacote stock do Cutefish.
- A ISO é copiada para o Ventoy **como arquivo**, nunca com `dd`.
- `/etc/anymous-firstboot-done` é removido durante a build e recriado no
  sistema anfitrião depois, para não repetir o primeiro boot.
