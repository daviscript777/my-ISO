#!/bin/bash
# Compila a ISO do Brisa Lite (precisa de root e do pacote live-build).
set -euo pipefail
cd "$(dirname "$0")"

# o upload pelo site do GitHub perde a permissão de execução
chmod +x auto/* config/hooks/live/*.chroot

export BOOT_EXTRA="${BOOT_EXTRA:-nomodeset}"

lb clean --purge || true
lb config
lb build

mkdir -p out
ISO="out/brisa-lite-$(date +%Y%m%d).iso"
mv live-image-amd64.hybrid.iso "$ISO"
( cd out && sha256sum "$(basename "$ISO")" > "$(basename "$ISO").sha256" )
ls -lh out
