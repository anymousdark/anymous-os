# Baixar a ISO 18.1-r5

A ISO completa tem **4,42 GiB** (4.747.051.008 bytes). O GitHub limita cada
arquivo de release a 2 GiB, por isso a ISO é publicada em **três partes** que
devem ser baixadas e unidas. O arquivo final precisa bater com o SHA256
abaixo; se não bater, não grave e baixe novamente.

**Release oficial:** <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r5>

## Arquivos publicados

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-18.1-r5-amd64.iso.part-00` | 1.992.294.400 bytes | `1d6f3bdb034be1847d826be7474347a1d935a1b541ce2f3e4d5d8ea546fc4e29` |
| `Anymous-18.1-r5-amd64.iso.part-01` | 1.992.294.400 bytes | `8e14783f74575599e9e376f917731842be9eb8584696c0df0047453e189b579e` |
| `Anymous-18.1-r5-amd64.iso.part-02` | 762.462.208 bytes | `ffd45c788689ee5a175566d217dcae6f9e6da1becdd31d4b29b95c4f8c81b699` |
| **ISO completa (após juntar)** | **4.747.051.008 bytes** | **`2ff66e57c6363afb9f6944a0d4200752b04b0a46224530fc613ab526a2045ced`** |

Os hashes das partes também estão em `SHA256SUMS.parts`; o hash da ISO
completa está em `SHA256SUMS.iso`.

## Opção 1 — baixar pelo navegador

1. Abra a página da release:
   <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r5>
2. Em **Assets**, baixe `Anymous-18.1-r5-amd64.iso.part-00`,
   `Anymous-18.1-r5-amd64.iso.part-01`,
   `Anymous-18.1-r5-amd64.iso.part-02` e `SHA256SUMS.parts`.
3. Junte as partes e confira o hash (comandos abaixo).

## Opção 2 — terminal Linux/macOS

```bash
mkdir -p ~/Downloads/anymous-18.1-r5
cd ~/Downloads/anymous-18.1-r5

BASE=https://github.com/anymousdark/anymous-os/releases/download/v18.1-r5
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r5-amd64.iso.part-00"
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r5-amd64.iso.part-01"
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r5-amd64.iso.part-02"
curl -fL --retry 3 -O "$BASE/SHA256SUMS.parts"

# Confere cada parte
sha256sum -c SHA256SUMS.parts

# Junta as três partes (a ordem importa)
cat Anymous-18.1-r5-amd64.iso.part-00 \
    Anymous-18.1-r5-amd64.iso.part-01 \
    Anymous-18.1-r5-amd64.iso.part-02 > Anymous-18.1-r5-amd64.iso

# Confere a ISO completa
sha256sum Anymous-18.1-r5-amd64.iso
```

O resultado do último comando deve ser exatamente:

```text
2ff66e57c6363afb9f6944a0d4200752b04b0a46224530fc613ab526a2045ced  Anymous-18.1-r5-amd64.iso
```

No macOS, troque `sha256sum` por `shasum -a 256`. O comando
`shasum -a 256 -c SHA256SUMS.parts` também valida as partes.

### Script pronto

O repositório inclui `scripts/baixar-iso.sh`, que baixa, verifica as partes,
junta e confere o SHA256 final:

```bash
curl -fL -O https://github.com/anymousdark/anymous-os/releases/download/v18.1-r5/baixar-iso.sh
bash baixar-iso.sh
```

O destino padrão é `./anymous-18.1-r5`; passe outro diretório como primeiro
argumento se quiser.

## Opção 3 — GitHub CLI

```bash
mkdir -p ~/Downloads/anymous-18.1-r5
cd ~/Downloads/anymous-18.1-r5

gh release download v18.1-r5 \
  --repo anymousdark/anymous-os \
  -p 'Anymous-18.1-r5-amd64.iso.part-*' \
  -p 'SHA256SUMS.parts'

sha256sum -c SHA256SUMS.parts
cat Anymous-18.1-r5-amd64.iso.part-* > Anymous-18.1-r5-amd64.iso
sha256sum Anymous-18.1-r5-amd64.iso
```

## Windows

No **PowerShell**:

```powershell
mkdir $HOME\Downloads\anymous-18.1-r5
cd $HOME\Downloads\anymous-18.1-r5

$base = "https://github.com/anymousdark/anymous-os/releases/download/v18.1-r5"
Invoke-WebRequest "$base/Anymous-18.1-r5-amd64.iso.part-00" -OutFile "Anymous-18.1-r5-amd64.iso.part-00"
Invoke-WebRequest "$base/Anymous-18.1-r5-amd64.iso.part-01" -OutFile "Anymous-18.1-r5-amd64.iso.part-01"
Invoke-WebRequest "$base/Anymous-18.1-r5-amd64.iso.part-02" -OutFile "Anymous-18.1-r5-amd64.iso.part-02"

Get-FileHash "Anymous-18.1-r5-amd64.iso.part-00" -Algorithm SHA256
Get-FileHash "Anymous-18.1-r5-amd64.iso.part-01" -Algorithm SHA256
Get-FileHash "Anymous-18.1-r5-amd64.iso.part-02" -Algorithm SHA256

cmd /c copy /b "Anymous-18.1-r5-amd64.iso.part-00"+"Anymous-18.1-r5-amd64.iso.part-01"+"Anymous-18.1-r5-amd64.iso.part-02" "Anymous-18.1-r5-amd64.iso"
Get-FileHash "Anymous-18.1-r5-amd64.iso" -Algorithm SHA256
```

Compare os quatro hashes com a tabela acima. O `copy /b` é obrigatório para
copiar os bytes sem alterar o conteúdo.

## Gravar no Ventoy

1. Monte o pendrive Ventoy.
2. Copie a ISO **como arquivo** para a raiz do pendrive.
3. **Nunca use `dd`** para “gravar” a ISO no Ventoy: o Ventoy precisa do
   arquivo intacto, não do conteúdo bruto no início do disco.
4. Confira novamente o SHA256 do arquivo copiado:

   ```bash
   sha256sum /run/media/$USER/VENTOY/Anymous-18.1-r5-amd64.iso
   ```

5. Boot pelo menu do Ventoy e escolha `Anymous 18.1`.

O volume interno da ISO é `OA_LIVE`; não o altere, pois o boot live depende
dele.

## Se algo falhar

- **Hash de uma parte diferente:** baixe novamente aquela parte; não tente
  “consertar” o arquivo.
- **Hash da ISO diferente:** confirme que baixou as três partes e que a ordem
  da concatenação é `part-00`, `part-01` e `part-02`.
- **Pendrive não aparece no Ventoy:** confira se a ISO foi copiada como
  arquivo e se o pendrive está com a estrutura Ventoy intacta.
- **Boot não chega ao desktop:** teste em outro pendrive/porta USB antes de
  regravar; o volume `OA_LIVE` e o menu do Ventoy devem estar corretos.
  A versão 18.1 corrige o loop de reinício causado pela falta do `live-boot`;
  a 18.1-r3 criou o stub `EFI/BOOT/grub.cfg`; a 18.1-r4 acrescenta o fallback
  `hd0,gpt1` nos stubs e carrega o módulo `loop` para o Waydroid; a 18.1-r5
  inclui o instalador Anymous no live e a app de transferência 1.0.2.
