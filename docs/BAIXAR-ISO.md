# Baixar a ISO 18.1-r4

A ISO completa tem **3,63 GiB** (3.897.638.912 bytes). O GitHub limita cada
arquivo de release a 2 GiB, por isso a ISO é publicada em **duas partes** que
devem ser baixadas e unidas. O arquivo final precisa bater com o SHA256
abaixo; se não bater, não grave e baixe novamente.

**Release oficial:** <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r4>

## Arquivos publicados

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-18.1-r4-amd64.iso.part-00` | 1.992.294.400 bytes | `712273074e4939024c467764685ee4c67a4775c97ec4e82351a08fcc2af7b0ad` |
| `Anymous-18.1-r4-amd64.iso.part-01` | 1.905.344.512 bytes | `8ae30baffe031e6fd769def71df736b0e5fb3fb107255371a3494a6e5dd8adab` |
| **ISO completa (após juntar)** | **3.897.638.912 bytes** | **`fd0a42a0b2c1cdea9e7dec876626bbab8259517b77e8cbdab05f5563d005b3b7`** |

Os hashes das partes também estão em `SHA256SUMS.parts`; o hash da ISO
completa está em `SHA256SUMS.iso`.

## Opção 1 — baixar pelo navegador

1. Abra a página da release:
   <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r4>
2. Em **Assets**, baixe `Anymous-18.1-r4-amd64.iso.part-00`,
   `Anymous-18.1-r4-amd64.iso.part-01` e `SHA256SUMS.parts`.
3. Junte as partes e confira o hash (comandos abaixo).

## Opção 2 — terminal Linux/macOS

```bash
mkdir -p ~/Downloads/anymous-18.1-r4
cd ~/Downloads/anymous-18.1-r4

BASE=https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r4-amd64.iso.part-00"
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r4-amd64.iso.part-01"
curl -fL --retry 3 -O "$BASE/SHA256SUMS.parts"

# Confere cada parte
sha256sum -c SHA256SUMS.parts

# Junta as duas partes (a ordem importa)
cat Anymous-18.1-r4-amd64.iso.part-00 \
    Anymous-18.1-r4-amd64.iso.part-01 > Anymous-18.1-r4-amd64.iso

# Confere a ISO completa
sha256sum Anymous-18.1-r4-amd64.iso
```

O resultado do último comando deve ser exatamente:

```text
fd0a42a0b2c1cdea9e7dec876626bbab8259517b77e8cbdab05f5563d005b3b7  Anymous-18.1-r4-amd64.iso
```

No macOS, troque `sha256sum` por `shasum -a 256`. O comando
`shasum -a 256 -c SHA256SUMS.parts` também valida as partes.

### Script pronto

O repositório inclui `scripts/baixar-iso.sh`, que baixa, verifica as partes,
junta e confere o SHA256 final:

```bash
curl -fL -O https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4/baixar-iso.sh
bash baixar-iso.sh
```

O destino padrão é `./anymous-18.1-r4`; passe outro diretório como primeiro
argumento se quiser.

## Opção 3 — GitHub CLI

```bash
mkdir -p ~/Downloads/anymous-18.1-r4
cd ~/Downloads/anymous-18.1-r4

gh release download v18.1-r4 \
  --repo anymousdark/anymous-os \
  -p 'Anymous-18.1-r4-amd64.iso.part-*' \
  -p 'SHA256SUMS.parts'

sha256sum -c SHA256SUMS.parts
cat Anymous-18.1-r4-amd64.iso.part-* > Anymous-18.1-r4-amd64.iso
sha256sum Anymous-18.1-r4-amd64.iso
```

## Windows

No **PowerShell**:

```powershell
mkdir $HOME\Downloads\anymous-18.1-r4
cd $HOME\Downloads\anymous-18.1-r4

$base = "https://github.com/anymousdark/anymous-os/releases/download/v18.1-r4"
Invoke-WebRequest "$base/Anymous-18.1-r4-amd64.iso.part-00" -OutFile "Anymous-18.1-r4-amd64.iso.part-00"
Invoke-WebRequest "$base/Anymous-18.1-r4-amd64.iso.part-01" -OutFile "Anymous-18.1-r4-amd64.iso.part-01"

Get-FileHash "Anymous-18.1-r4-amd64.iso.part-00" -Algorithm SHA256
Get-FileHash "Anymous-18.1-r4-amd64.iso.part-01" -Algorithm SHA256

cmd /c copy /b "Anymous-18.1-r4-amd64.iso.part-00"+"Anymous-18.1-r4-amd64.iso.part-01" "Anymous-18.1-r4-amd64.iso"
Get-FileHash "Anymous-18.1-r4-amd64.iso" -Algorithm SHA256
```

Compare os três hashes com a tabela acima. O `copy /b` é obrigatório para
copiar os bytes sem alterar o conteúdo.

## Gravar no Ventoy

1. Monte o pendrive Ventoy.
2. Copie a ISO **como arquivo** para a raiz do pendrive.
3. **Nunca use `dd`** para “gravar” a ISO no Ventoy: o Ventoy precisa do
   arquivo intacto, não do conteúdo bruto no início do disco.
4. Confira novamente o SHA256 do arquivo copiado:

   ```bash
   sha256sum /run/media/$USER/VENTOY/Anymous-18.1-r4-amd64.iso
   ```

5. Boot pelo menu do Ventoy e escolha `Anymous 18.1`.

O volume interno da ISO é `OA_LIVE`; não o altere, pois o boot live depende
dele.

## Se algo falhar

- **Hash de uma parte diferente:** baixe novamente aquela parte; não tente
  “consertar” o arquivo.
- **Hash da ISO diferente:** confirme que baixou as duas partes e que a ordem
  da concatenação é `part-00` e `part-01`.
- **Pendrive não aparece no Ventoy:** confira se a ISO foi copiada como
  arquivo e se o pendrive está com a estrutura Ventoy intacta.
- **Boot não chega ao desktop:** teste em outro pendrive/porta USB antes de
  regravar; o volume `OA_LIVE` e o menu do Ventoy devem estar corretos.
  A versão 18.1 corrige o loop de reinício causado pela falta do `live-boot`;
  a 18.1-r3 criou o stub `EFI/BOOT/grub.cfg`; a 18.1-r4 acrescenta o fallback
  `hd0,gpt1` nos stubs e carrega o módulo `loop` para o Waydroid.
