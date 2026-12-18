# Nautilus v2 (Anymous)

Nautilus 48.3 compilado a partir do código-fonte com funções extra. O binário
instala-se em `/usr/local` e o Nautilus do sistema continua intacto em
`/usr/bin/nautilus` como alternativa.

## O que muda

- **Encriptar…** e **Desencriptar** no menu de contexto (GPG simétrico,
  AES-256). Pastas são primeiro empacotadas em `.tar.gz`; o tar é apagado
  depois de encriptado com sucesso.
- Nome da aplicação: **Nautilus v2** e `--version` mostra
  `Nautilus v2 48.3 (Anymous)`.

O patch completo está em `0001-nautilus-v2-anymous.patch`.

## Reconstruir

```bash
# 1. código-fonte (espelho Debian)
cd ~/anymous-nautilus
curl -fLO https://deb.debian.org/debian/pool/main/n/nautilus/nautilus_48.3.orig.tar.xz
tar xf nautilus_48.3.orig.tar.xz
cd nautilus-48.3
patch -p1 < ../0001-nautilus-v2-anymous.patch

# 2. dependências de build (Debian 13)
sudo apt install libadwaita-1-dev libcloudproviders-dev libfontconfig-dev \
  libgexiv2-dev libglib2.0-dev libgnome-autoar-0-dev libgnome-desktop-4-dev \
  libgstreamer-plugins-base1.0-dev libgtk-4-dev libpango1.0-dev \
  libportal-gtk4-dev libselinux1-dev libtinysparql-dev \
  libtracker-sparql-3.0-dev meson ninja-build shared-mime-info \
  desktop-file-utils libgirepository1.0-dev gir1.2-gio-2.0-dev

# 3. compilar e instalar
meson setup build --prefix=/usr/local -Ddocs=false -Dtests=none \
  -Dintrospection=false -Dselinux=false
ninja -C build
sudo ninja -C build install
glib-compile-schemas /usr/local/share/glib-2.0/schemas
```

## Notas

- As extensões do sistema (`/usr/lib/.../nautilus/extensions-4`) não são
  carregadas por esta build; as nossas ficam em `/usr/local/lib/...`.
- Para voltar ao Nautilus original basta remover `/usr/local/bin/nautilus`
  (ou usar `/usr/bin/nautilus`).
