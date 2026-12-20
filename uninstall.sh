#!/usr/bin/env bash
set -euo pipefail
if [ "$(id -u)" -ne 0 ]; then echo "Rode com sudo: sudo ./uninstall.sh" >&2; exit 1; fi
sed -i -E '\#^GRUB_THEME="/boot/grub/themes/menu-grub/theme.txt"#d; /^GRUB_GFXMODE=1920x1080,auto$/d; /^GRUB_GFXPAYLOAD_LINUX=keep$/d' /etc/default/grub
rm -rf /boot/grub/themes/menu-grub
update-grub
echo "Tema removido. O backup de /etc/default/grub ficou como /etc/default/grub.bak-menu-grub-*"
