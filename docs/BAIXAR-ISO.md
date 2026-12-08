# Baixar a ISO 18.1-r2

A ISO completa tem **4,24 GiB** (4.551.966.720 bytes). O GitHub limita cada
arquivo de release a 2 GiB, por isso a ISO é publicada em **três partes** que
devem ser baixadas e unidas. O arquivo final precisa bater com o SHA256
abaixo; se não bater, não grave e baixe novamente.

**Release oficial:** <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r2>

## Arquivos publicados

| Arquivo | Tamanho | SHA256 |
|---|---:|---|
| `Anymous-18.1-r2-amd64.iso.part-00` | 1.992.294.400 bytes | `830f45dc6b7f3f3b83ac0c1f2e2b37d35154275f5fb5cfd8d0013854c54ea570` |
| `Anymous-18.1-r2-amd64.iso.part-01` | 1.992.294.400 bytes | `0193ef3fb5f72103b7f99a02a287b9f821dff1e5dbf372e27f890c0684ac6f32` |
| `Anymous-18.1-r2-amd64.iso.part-02` | 567.377.920 bytes | `4f6d781f3f784eb17dd4d142e3deded97fe7d3115dd792cce4842b0bf128f288` |
| **ISO completa (após juntar)** | **4.551.966.720 bytes** | **`0939506672afd59c46b60b4f4bb2f2591d9fa1d9a859b2eb514d6831444bcc34`** |

Os hashes das partes também estão em `SHA256SUMS.parts`; o hash da ISO
completa está em `SHA256SUMS`.

## Opção 1 — baixar pelo navegador

1. Abra a página da release:
   <https://github.com/anymousdark/anymous-os/releases/tag/v18.1-r2>
2. Em **Assets**, baixe `Anymous-18.1-r2-amd64.iso.part-00`,
   `Anymous-18.1-r2-amd64.iso.part-01`, `Anymous-18.1-r2-amd64.iso.part-02` e
   `SHA256SUMS.parts`.
3. Junte as partes e confira o hash (comandos abaixo).

## Opção 2 — terminal Linux/macOS

```bash
mkdir -p ~/Downloads/anymous-18.1-r2
cd ~/Downloads/anymous-18.1-r2

BASE=https://github.com/anymousdark/anymous-os/releases/download/v18.1-r2
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r2-amd64.iso.part-00"
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r2-amd64.iso.part-01"
curl -fL --retry 3 -O "$BASE/Anymous-18.1-r2-amd64.iso.part-02"
curl -fL --retry 3 -O "$BASE/SHA256SUMS.parts"

# Confere cada parte
sha256sum -c SHA256SUMS.parts

# Junta as três partes (a ordem importa)
cat Anymous-18.1-r2-amd64.iso.part-00 \
    Anymous-18.1-r2-amd64.iso.part-01 \
    Anymous-18.1-r2-amd64.iso.part-02 > Anymous-18.1-r2-amd64.iso

# Confere a ISO completa
sha256sum Anymous-18.1-r2-amd64.iso
```

O resultado do último comando deve ser exatamente:

```text
0939506672afd59c46b60b4f4bb2f2591d9fa1d9a859b2eb514d6831444bcc34  Anymous-18.1-r2-amd64.iso
```

No macOS, troque `sha256sum` por `shasum -a 256`. O comando
`shasum -a 256 -c SHA256SUMS.parts` também valida as partes.

### Script pronto

O repositório inclui `scripts/baixar-iso.sh`, que baixa, verifica as partes,
junta e confere o SHA256 final:

```bash
curl -fL -O https://github.com/anymousdark/anymous-os/releases/download/v18.1-r2/baixar-iso.sh
bash baixar-iso.sh
```

O destino padrão é `./anymous-18.1-r2`; passe outro diretório como primeiro
argumento se quiser.

## Opção 3 — GitHub CLI

```bash
mkdir -p ~/Downloads/anymous-18.1-r2
cd ~/Downloads/anymous-18.1-r2

gh release download v18.1-r2 \
  --repo anymousdark/anymous-os \
  -p 'Anymous-18.1-r2-amd64.iso.part-*' \
  -p 'SHA256SUMS.parts'

sha256sum -c SHA256SUMS.parts
cat Anymous-18.1-r2-amd64.iso.part-* > Anymous-18.1-r2-amd64.iso
sha256sum Anymous-18.1-r2-amd64.iso
```

## Windows

No **PowerShell**:

```powershell
mkdir $HOME\Downloads\anymous-18.1-r2
cd $HOME\Downloads\anymous-18.1-r2

$base = "https://github.com/anymousdark/anymous-os/releases/download/v18.1-r2"
Invoke-WebRequest "$base/Anymous-18.1-r2-amd64.iso.part-00" -OutFile "Anymous-18.1-r2-amd64.iso.part-00"
Invoke-WebRequest "$base/Anymous-18.1-r2-amd64.iso.part-01" -OutFile "Anymous-18.1-r2-amd64.iso.part-01"
Invoke-WebRequest "$base/Anymous-18.1-r2-amd64.iso.part-02" -OutFile "Anymous-18.1-r2-amd64.iso.part-02"

Get-FileHash "Anymous-18.1-r2-amd64.iso.part-00" -Algorithm SHA256
Get-FileHash "Anymous-18.1-r2-amd64.iso.part-01" -Algorithm SHA256
Get-FileHash "Anymous-18.1-r2-amd64.iso.part-02" -Algorithm SHA256

cmd /c copy /b "Anymous-18.1-r2-amd64.iso.part-00"+"Anymous-18.1-r2-amd64.iso.part-01"+"Anymous-18.1-r2-amd64.iso.part-02" "Anymous-18.1-r2-amd64.iso"
Get-FileHash "Anymous-18.1-r2-amd64.iso" -Algorithm SHA256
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
   sha256sum /run/media/$USER/VENTOY/Anymous-18.1-r2-amd64.iso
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
  A versão 18.1 corrige o loop de reinício causado pela falta do `live-boot`,
  e a 18.1-r2 corrige o reset de fallback causado pela falta de
  `EFI/BOOT/grub.cfg`.
