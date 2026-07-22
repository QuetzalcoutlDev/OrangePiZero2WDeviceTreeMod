# Modificación del archivo de arranque (device tree) de la Orange PI Zero 2W

Estás modificaciones del archivo, lo que hacen, es activar el puerto USB-C de datos de la Orange Pi Zero 2W, para permitir su uso como USB de datos para colocar un HUB USB o un Teclado.

Se modifican las siguientes lineas de esta manera:
```c
...
usb@5100000 {
  ...
  dr_mode="host"
  ...
}

usb@5101400 {
  ...
  status = "okay";
  ...
};

usb@5101000 {
  ...
  status = "okay";
  ...
};
...
```

Puedes ejecutar el comando `find /boot -name "*zero2w*.dtb"`, para comprobar el nombre del archivo y después realizar los pasos siguientes:

Puedes clonar este repositorio para poder ejecutar `autoconfig.sh`
```bash
git clone https://github.com/QuetzalcoutlDev/OrangePiZero2WDeviceTreeMod.git
cd OrangePiZero2WDeviceTreeMod
```

Puedes ejecutar la autoconfiguración como:
```bash
sudo bash autoconfig.sh
```

O puedes generar tus propios archivos .dtb y .dts usando:
```bash
sudo bash generate_files.sh
```

# Hacer una copia del archivo original en la carpeta actual 

Para poder comenzar a hacer cambios, deberás primero, copiar el archivo .dtb, a la ruta de trabajo de está manera:

```bash
cp /boot/dtb-6.18.38-current-sunxi64/allwinner/sun50i-h618-orangepi-zero2w.dtb ./current.dtb
```

Después toca descompilar el archivo .dtb en .dts, que es un formato legible para poder editarlo, se hace de está manera:

```bash
dtc -I dtb -O dts -o ./device_tree.dts ./current.dtb
```

Después puedes hacer:

```
nano ./device_tree.dts
```

(Aunque puedes usar cualquier editor)

Dentro de nano buscar las palabras "USB", usando `CTRL+W` o cualquier editor usando `CTRL+H`, lo importante es que busques las lineas que empiezan por `usb@5100000`, `usb@5101400` y `usb@5101000`.

Solo buscas las lineas `dr_mode` y `status`, y reemplazas sus valores para que queden así:
```c
...
usb@5100000 {
  ...
  dr_mode="host"
  ...
}

usb@5101400 {
  ...
  status = "okay";
  ...
};

usb@5101000 {
  ...
  status = "okay";
  ...
};
...
```

# Compilar el archivo .dts a .dtb

Una vez editado el archivo, solo debes compilarlo nuevamente:

```bash
dtc -I dts -O dtb -o ~/modified.dtb ~/device_tree.dts
```

Una vez compilado, debes hacer copia de seguridad del archivo .dtb original:

```bash
sudo cp /boot/dtb-6.18.38-current-sunxi64/allwinner/sun50i-h618-orangepi-zero2w.dtb /boot/dtb-6.18.38-current-sunxi64/allwinner/sun50i-h618-orangepi-zero2w.dtb.bak
```

> [!NOTE]
> Modificar incorrectamente el archivo .dts, a la hora de compilarlo a .dtb y colocarlo en la OPI, puede causar problemas.

Una vez guardada la copia de respaldo, toca copiar el archivo modificado hacia la ruta del archivo original para reemplazarlo

```bash
sudo cp ./modified.dtb /boot/dtb-6.18.38-current-sunxi64/allwinner/sun50i-h618-orangepi-zero2w.dtb
```

Ya copiado, solo toca reiniciar y probar

```bash
sudo reboot
```
