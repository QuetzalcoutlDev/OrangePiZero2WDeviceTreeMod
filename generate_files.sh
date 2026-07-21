#!/bin/bash

BOOT_NAME=$(find /boot -name "*zero2w*.dtb" | head -n 1)

echo "Buscando archivos .dtb..."

cp "$BOOT_NAME" ./current.dtb

echo "Descompilando archivo en formato ...."
dtc -I dtb -O dts -o ./device_tree.dts ./current.dtb

sleep 1
echo "Archivos generados, puedes modificar el .dts."
