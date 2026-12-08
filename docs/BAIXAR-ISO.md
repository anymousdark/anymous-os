# Baixar a ISO 18.1-r3

A ISO completa tem **3,38 GiB** (3.623.878.656 bytes). O GitHub limita cada
arquivo de release a 2 GiB, por isso a ISO é publicada em **duas partes** que
devem ser baixadas e unidas. O arquivo final precisa bater com o SHA256
abaixo; se não bater, não grave e baixe novamente.

**Release oficial:** <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r3>

## Arquivos publicados

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-18.1-r3-amd64.iso.part-00` | 1.992.294.400 bytes | `a43d3f7854778565e8b7d56f974f066f4a043efded4f1be289d1f37d90cd0fe9` |
| `Anymous-18.1-r3-amd64.iso.part-01` | 1.631.584.256 bytes | `710a701439c51a2c7be3e35e45d7a8c17d5daae6512fc94ca06cf6f8294b3179` |
| **ISO completa (após juntar)** | **3.623.878.656 bytes** | **`cd2190f64b0c119ce9a3ce456bcd9e25635e32efb45c3053791c9f2862162f60`** |

Os hashes das partes também estão em `SHA256SUMS.parts`; o hash da ISO
completa está em `SHA256SUMS.iso`.

## Opção 1 — baixar pelo navegador

1. Abra a página da release:
   <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r3>
2. Em **Assets**, baixe `Anymous-18.1-r3-amd64.iso.part-00`,
   `Anymous-18.1-r3-amd64.iso.part-01` e `SHA256SUMS.parts`.
3. Junte as partes e confira o hash (comandos abaixo).

## Opção 2 — terminal Linux/macOS

```bash
mkdir -p ~/Downloads/anymous-18.1-r3
cd ~/Downloads/anymous-18.1-r3

BASE=https://github.com/anymousdark/anymous-os/releases/download/v18.1-r3
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r3-amd64.iso.part-00"
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r3-amd64.iso.part-01"
curl -fL --retry 3 -O "$BASE/SHA256SUMS.parts"

# Confere cada parte
sha256sum -c SHA256SUMS.parts

# Junta as duas partes (a ordem importa)
cat Anymous-18.1-r3-amd64.iso.part-00 \
    Anymous-18.1-r3-amd64.iso.part-01 > Anymous-18.1-r3-amd64.iso

# Confere a ISO completa
sha256sum Anymous-18.1-r3-amd64.iso
```

O resultado do último comando deve ser exatamente:

```text
cd2190f64b0c119ce9a3ce456bcd9e25635e32efb45c3053791c9f2862162f60  Anymous-18.1-r3-amd64.iso
```

No macOS, troque `sha256sum` por `shasum -a 256`. O comando
`shasum -a 256 -c SHA256SUMS.parts` também valida as partes.

### Script pronto

O repositório inclui `scripts/baixar-iso.sh`, que baixa, verifica as partes,
junta e confere o SHA256 final:

```bash
curl -fL -O https://github.com/anymousdark/anymous-os/releases/download/v18.1-r3/baixar-iso.sh
bash baixar-iso.sh
```

O destino padrão é `./anymous-18.1-r3`; passe outro diretório como primeiro
argumento se quiser.

## Opção 3 — GitHub CLI

```bash
mkdir -p ~/Downloads/anymous-18.1-r3
cd ~/Downloads/anymous-18.1-r3

gh release download v18.1-r3 \
  --repo anymousdark/anymous-os \
  -p 'Anymous-18.1-r3-amd64.iso.part-*' \
  -p 'SHA256SUMS.parts'

sha256sum -c SHA256SUMS.parts
cat Anymous-18.1-r3-amd64.iso.part-* > Anymous-18.1-r3-amd64.iso
sha256sum Anymous-18.1-r3-amd64.iso
```

## Windows

No **PowerShell**:

```powershell
mkdir $HOME\Downloads\anymous-18.1-r3
cd $HOME\Downloads\anymous-18.1-r3

$base = "https://github.com/anymousdark/anymous-os/releases/download/v18.1-r3"
Invoke-WebRequest "$base/Anymous-18.1-r3-amd64.iso.part-00" -OutFile "Anymous-18.1-r3-amd64.iso.part-00"
Invoke-WebRequest "$base/Anymous-18.1-r3-amd64.iso.part-01" -OutFile "Anymous-18.1-r3-amd64.iso.part-01"

Get-FileHash "Anymous-18.1-r3-amd64.iso.part-00" -Algorithm SHA256
Get-FileHash "Anymous-18.1-r3-amd64.iso.part-01" -Algorithm SHA256

cmd /c copy /b "Anymous-18.1-r3-amd64.iso.part-00"+"Anymous-18.1-r3-amd64.iso.part-01" "Anymous-18.1-r3-amd64.iso"
Get-FileHash "Anymous-18.1-r3-amd64.iso" -Algorithm SHA256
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
   sha256sum /run/media/$USER/VENTOY/Anymous-18.1-r3-amd64.iso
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
  A versão 18.1 corrige o loop de reinício causado pela falta do `live-boot`,
  e a 18.1-r3 corrige o reset de fallback causado pela falta de
  `EFI/BOOT/grub.cfg`.
