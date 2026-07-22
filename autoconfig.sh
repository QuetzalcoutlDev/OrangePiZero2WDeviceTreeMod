#!/bin/bash

BOOT_NAME=$(find /boot -name "*zero2w*.dtb" | head -n 1)

# Verificar si el script se está ejecutando como root
if [ "$EUID" -ne 0 ]; then
  echo "Ejecuta este script usando sudo: sudo bash $0"
  exit 1
fi


echo "Iniciando..."
sleep 1

echo "ADVERTENCIA: Modificar incorrectamente el archivo device tree, puede causar que el dispositivo no encienda, asegurese de no tener nada importante abierto durante la ejecución de este script...

NOTA: Este script toma en cuenta, que ya modifico el archivo .dts y lo compilo en .dtb..."

sleep 1

read -p "¿Deseas continuar? [s/n]: " -n 1 response
echo ""

case "$response" in
    s|S)
        echo "Guardando copia de seguridad..."
        cp "$BOOT_NAME" "$BOOT_NAME.bak"

        echo "Copiando archivo modificado..."
        cp ./modified.dtb "$BOOT_NAME"

        echo "Reiniciando..."

        reboot
        ;;
    n|N)
        echo "Saliendo..."
        exit 1
        ;;
    *)
        echo "Opción no valida..."
        exit 1
        ;;
esac
