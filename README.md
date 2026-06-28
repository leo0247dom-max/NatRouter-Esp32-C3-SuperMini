# ESP32-C3 Router — Firmware v1.0.0 (bundle de fábrica)

Imágenes listas para flashear un **ESP32-C3 (4 MB)** por primera vez. Incluye bootloader, tabla de
particiones, OTA data, aplicación y filesystem SPIFFS (panel web).

## Opción A — imagen única (recomendada)
Una sola imagen a offset `0x0`:
```
esptool.py --chip esp32c3 --port <PUERTO> --baud 460800 write_flash 0x0 factory-4MB.bin
```
o simplemente:
```
./flash.sh <PUERTO>          # ej: ./flash.sh /dev/cu.usbmodem14101
```

## Opción B — binarios individuales
| Offset | Archivo | Contenido |
|--------|---------|-----------|
| `0x0` | `bootloader.bin` | 2nd-stage bootloader |
| `0x8000` | `partitions.bin` | tabla de particiones (ver `partitions.csv`) |
| `0xf000` | `ota_data_initial.bin` | datos OTA iniciales |
| `0x20000` | `firmware.bin` | aplicación (partición `ota_0`) |
| `0x320000` | `spiffs.bin` | panel web (partición `spiffs`) |

```
esptool.py --chip esp32c3 --port <PUERTO> --baud 460800 write_flash \
  --flash_mode dio --flash_freq 80m --flash_size 4MB \
  0x0 bootloader.bin 0x8000 partitions.bin 0xf000 ota_data_initial.bin \
  0x20000 firmware.bin 0x320000 spiffs.bin
```

## Borrado total (opcional, si el chip venía con otra config)
```
esptool.py --chip esp32c3 --port <PUERTO> erase_flash
```

## Primer arranque
- Crea el AP **`ESP32-Router`** (contraseña `router1234`).
- Panel en **http://192.168.4.1** — login Basic Auth **`admin` / `admin`**.
- Actualizaciones posteriores: por OTA desde el panel (#system) o `pio run -t upload`.

Flash: dio / 80 MHz / 4 MB.  Chip: ESP32-C3.
