#!/usr/bin/env bash
set -euo pipefail
THEME_NAME="menu-grub"
SRC_DIR="$(cd "$(dirname "$0")/theme" && pwd)"
DEST="/boot/grub/themes/$THEME_NAME"

if [ "$(id -u)" -ne 0 ]; then
  echo "Rode com sudo: sudo ./install.sh" >&2; exit 1
fi
command -v update-grub >/dev/null || { echo "update-grub nao encontrado (este script e para Ubuntu/Debian)." >&2; exit 1; }
command -v grub-mkfont >/dev/null || { echo "grub-mkfont nao encontrado. Instale: sudo apt install grub-common" >&2; exit 1; }

FONT_BOLD="$(fc-match -f '%{file}' 'DejaVu Sans:bold' 2>/dev/null || true)"
FONT_MONO="$(fc-match -f '%{file}' 'DejaVu Sans Mono:bold' 2>/dev/null || true)"
[ -f "$FONT_BOLD" ] && [ -f "$FONT_MONO" ] || { echo "Fontes DejaVu nao encontradas. Instale: sudo apt install fonts-dejavu-core" >&2; exit 1; }

mkdir -p "$DEST"
cp "$SRC_DIR"/* "$DEST"/
grub-mkfont -n "DejaVu Sans Bold" -s 54 -o "$DEST/dejavu-bold-54.pf2" "$FONT_BOLD"
grub-mkfont -n "DejaVu Sans Bold" -s 30 -o "$DEST/dejavu-bold-30.pf2" "$FONT_BOLD"
grub-mkfont -n "DejaVu Sans Mono Bold" -s 20 -o "$DEST/dejavu-mono-bold-20.pf2" "$FONT_MONO"

cp -a /etc/default/grub "/etc/default/grub.bak-menu-grub-$(date +%Y%m%d%H%M%S)"
# Remove definicoes antigas destas chaves e grava as novas
sed -i -E '/^GRUB_THEME=/d; /^GRUB_GFXMODE=/d; /^GRUB_GFXPAYLOAD_LINUX=/d' /etc/default/grub
{
  echo "GRUB_THEME=\"$DEST/theme.txt\""
  echo "GRUB_GFXMODE=1920x1080,auto"
  echo "GRUB_GFXPAYLOAD_LINUX=keep"
} >> /etc/default/grub

update-grub
echo "Tema instalado. Reinicie para ver. Para remover: sudo ./uninstall.sh"
