#!/usr/bin/env bash
# Flasheo de fábrica (primera vez) — ESP32-C3 Router v1.0.0
# Uso:  ./flash.sh [PUERTO]     (ej: ./flash.sh /dev/cu.usbmodem14101)
set -e
PORT="${1:-/dev/ttyUSB0}"
DIR="$(cd "$(dirname "$0")" && pwd)"

# Localiza esptool (CLI, módulo de python, o el de PlatformIO)
if command -v esptool.py >/dev/null 2>&1; then ESPTOOL="esptool.py"
elif python3 -c "import esptool" 2>/dev/null; then ESPTOOL="python3 -m esptool"
elif [ -f "$HOME/.platformio/packages/tool-esptoolpy/esptool.py" ]; then
  ESPTOOL="$HOME/.platformio/penv/bin/python $HOME/.platformio/packages/tool-esptoolpy/esptool.py"
else echo "esptool no encontrado (pip install esptool)"; exit 1; fi

echo ">> Flasheando imagen única factory-4MB.bin en $PORT"
$ESPTOOL --chip esp32c3 --port "$PORT" --baud 460800 \
  write_flash --flash_mode dio --flash_freq 80m --flash_size 4MB \
  0x0 "$DIR/factory-4MB.bin"

echo ">> Listo. El router crea el AP 'ESP32-Router' (pass router1234) en http://192.168.4.1"
