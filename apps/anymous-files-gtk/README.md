# Anymous Ficheiros

Gestor de ficheiros do Anymous OS, em **GTK3** com o tema **MacTahoe-Dark**.
Abre sempre com privilégios de administrador (`pkexec`) para poder gerir e
apagar qualquer ficheiro do sistema.

![Captura](docs/screenshot.png)

## Funcionalidades

- Navegação com histórico (voltar/avançar), subir e barra de caminho em
  breadcrumbs; `Ctrl+L` para editar o caminho.
- Barra lateral com Início, Transferências, Documentos, Imagens, Música,
  Vídeos, Ambiente de trabalho, Sistema e Lixeira.
- Lista de ficheiros com ícone, nome, tamanho e data; colunas ordenáveis e
  pastas primeiro.
- **Ícones por tipo de ficheiro** (estilo Material Icon Theme do VS Code):
  C/C++, Python, JavaScript, TypeScript, React, JSON, Markdown, shell, YAML,
  XML, imagens, áudio, vídeo, arquivos, PDF, `.deb`, ISO, GPG, etc.
- Pesquisa por nome na pasta atual.
- Ficheiros ocultos (`Ctrl+H`).
- Operações: copiar, cortar, colar, renomear, mover para o lixo, eliminar
  para sempre (com confirmação) e criar pasta.
- **Comprimir** a seleção em `.zip`, `.tar.gz` ou `.tar.xz`.
- **Extrair aqui** arquivos `.zip` e `.tar*`.
- **Encriptar** (`gpg` simétrico, AES-256) ficheiros ou pastas (as pastas são
  primeiro empacotadas em `.tar.gz`) e **desencriptar** ficheiros `.gpg`.
- **Propriedades**: tipo, tamanho, datas, dono, permissões e caminho.
- Duplo clique abre pastas na app e ficheiros na aplicação predefinida do
  utilizador.

## Atalhos

| Atalho | Ação |
|---|---|
| `Ctrl+L` | Editar caminho |
| `Ctrl+H` | Mostrar/ocultar ficheiros ocultos |
| `Ctrl+C` / `Ctrl+X` / `Ctrl+V` | Copiar / cortar / colar |
| `Ctrl+A` | Selecionar tudo |
| `Ctrl+Shift+N` | Nova pasta |
| `F2` | Renomear |
| `F5` | Atualizar |
| `Delete` | Mover para o lixo |
| `Shift+Delete` | Eliminar para sempre |
| `Backspace` | Subir |
| `Alt+←` / `Alt+→` | Voltar / avançar |

## Build e instalação

Requer `libgtk-3-dev`.

```bash
cmake -S . -B build -DCMAKE_INSTALL_PREFIX=/usr
cmake --build build -j1
sudo cmake --install build
sudo update-desktop-database /usr/share/applications
sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor
```

## Privilégios

O binário verifica `geteuid()`: se não for root, relança-se via `pkexec`
preservando as variáveis da sessão (Wayland, `HOME`, D-Bus). A política
`org.anymous.files.policy` pede autenticação de administrador
(`auth_admin`) em cada execução.

## Limitações atuais

- As operações de cópia/movimento são síncronas (a interface espera pelo fim).
- A pesquisa filtra a pasta atual; não desce recursivamente.
- Sem vistas em grelha, miniaturas ou separadores.
