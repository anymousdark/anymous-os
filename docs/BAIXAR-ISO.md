# Baixar a ISO 12.8

A ISO completa tem **3,14 GiB** (3.375.759.360 bytes). O GitHub limita cada
arquivo de release a 2 GiB, por isso a ISO é publicada em **duas partes** que
devem ser baixadas e unidas. O arquivo final precisa bater com o SHA256
abaixo; se não bater, não grave e baixe novamente.

**Release oficial:** <https://github.com/anymousdark/anymous-os/releases/tag/v12.8>

## Arquivos publicados

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-12.8-amd64.iso.part1` | 1.992.294.400 bytes | `0b74fe81f70ac2c26beed731f67065d1709fda2813847209c22bb608d8ef6639` |
| `Anymous-12.8-amd64.iso.part2` | 1.383.464.960 bytes | `5902d0c5b1ad7403b29e624214236fde506acf39830beb57b54dbf1cfc8f9456` |
| **ISO completa (após juntar)** | **3.375.759.360 bytes** | **`1a9ee16d5865103f195c3aaa9275c87f9890d6e18a27fb323ef38bd29d751d94`** |

Os hashes das partes também estão em `SHA256SUMS.parts`; o hash da ISO
completa está em `SHA256SUMS`.

## Opção 1 — baixar pelo navegador

1. Abra a página da release:
   <https://github.com/anymousdark/anymous-os/releases/tag/v12.8>
2. Em **Assets**, baixe `Anymous-12.8-amd64.iso.part1`,
   `Anymous-12.8-amd64.iso.part2` e `SHA256SUMS.parts`.
3. Junte as partes e confira o hash (comandos abaixo).

## Opção 2 — terminal Linux/macOS

```bash
mkdir -p ~/Downloads/anymous-12.8
cd ~/Downloads/anymous-12.8

BASE=https://github.com/anymousdark/anymous-os/releases/download/v12.8
curl -fL --retry 3 -O "$BASE/Anymous-12.8-amd64.iso.part1"
curl -fL --retry 3 -O "$BASE/Anymous-12.8-amd64.iso.part2"
curl -fL --retry 3 -O "$BASE/SHA256SUMS.parts"

# Confere cada parte
sha256sum -c SHA256SUMS.parts

# Junta as duas partes
cat Anymous-12.8-amd64.iso.part1 \
    Anymous-12.8-amd64.iso.part2 > Anymous-12.8-amd64.iso

# Confere a ISO completa
sha256sum Anymous-12.8-amd64.iso
```

O resultado do último comando deve ser exatamente:

```text
1a9ee16d5865103f195c3aaa9275c87f9890d6e18a27fb323ef38bd29d751d94  Anymous-12.8-amd64.iso
```

No macOS, troque `sha256sum` por `shasum -a 256`. O comando
`shasum -a 256 -c SHA256SUMS.parts` também valida as partes.

### Script pronto

O repositório inclui `scripts/baixar-iso.sh`, que baixa, verifica as partes,
junta e confere o SHA256 final:

```bash
curl -fL -O https://raw.githubusercontent.com/anymousdark/anymous-os/main/scripts/baixar-iso.sh
bash baixar-iso.sh
```

O destino padrão é `./anymous-12.8`; passe outro diretório como primeiro
argumento se quiser.

## Opção 3 — GitHub CLI

```bash
mkdir -p ~/Downloads/anymous-12.8
cd ~/Downloads/anymous-12.8

gh release download v12.8 \
  --repo anymousdark/anymous-os \
  -p 'Anymous-12.8-amd64.iso.part*' \
  -p 'SHA256SUMS.parts'

sha256sum -c SHA256SUMS.parts
cat Anymous-12.8-amd64.iso.part1 Anymous-12.8-amd64.iso.part2 > Anymous-12.8-amd64.iso
sha256sum Anymous-12.8-amd64.iso
```

## Windows

No **PowerShell**:

```powershell
mkdir $HOME\Downloads\anymous-12.8
cd $HOME\Downloads\anymous-12.8

$base = "https://github.com/anymousdark/anymous-os/releases/download/v12.8"
Invoke-WebRequest "$base/Anymous-12.8-amd64.iso.part1" -OutFile "Anymous-12.8-amd64.iso.part1"
Invoke-WebRequest "$base/Anymous-12.8-amd64.iso.part2" -OutFile "Anymous-12.8-amd64.iso.part2"

Get-FileHash "Anymous-12.8-amd64.iso.part1" -Algorithm SHA256
Get-FileHash "Anymous-12.8-amd64.iso.part2" -Algorithm SHA256

cmd /c copy /b "Anymous-12.8-amd64.iso.part1"+"Anymous-12.8-amd64.iso.part2" "Anymous-12.8-amd64.iso"
Get-FileHash "Anymous-12.8-amd64.iso" -Algorithm SHA256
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
   sha256sum /run/media/$USER/VENTOY/Anymous-12.8-amd64.iso
   ```

5. Boot pelo menu do Ventoy e escolha `Anymous 12.8`.

O volume interno da ISO é `OA_LIVE`; não o altere, pois o boot live depende
dele.

## Se algo falhar

- **Hash de uma parte diferente:** baixe novamente aquela parte; não tente
  “consertar” o arquivo.
- **Hash da ISO diferente:** confirme que baixou as duas partes e que a ordem
  da concatenação é `part1` e depois `part2`.
- **Pendrive não aparece no Ventoy:** confira se a ISO foi copiada como
  arquivo e se o pendrive está com a estrutura Ventoy intacta.
- **Boot não chega ao desktop:** teste em outro pendrive/porta USB antes de
  regravar; o volume `OA_LIVE` e o menu do Ventoy devem estar corretos.
