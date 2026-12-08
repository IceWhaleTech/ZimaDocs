---
title: Guía para arreglar el hot-plug SATA del ZimaBlade
description: "Soluciona la detección de discos SATA en el ZimaBlade con ZimaOS: un script de un clic que desactiva la gestión de energía del enlace SATA para que se detecten los discos en caliente."
type: Docs
tip: No elimines este bloque de Front Matter. El campo description se utiliza como resumen del artículo; si se deja vacío, se utilizará el primer párrafo.
---

Esta guía se aplica a un ZimaBlade con ZimaOS en el que un disco SATA insertado no se detecta (quitar el disco funciona, pero insertarlo no hace nada).

## Por qué ocurre

Cuando insertas un disco SATA en un ZimaBlade mientras está en funcionamiento, el sistema puede no detectarlo. Esto ocurre porque el modo de ahorro de energía del disco pone su controlador en "suspensión", por lo que se pierde la señal de inserción del nuevo disco. El script de un clic que aparece a continuación desactiva este modo de ahorro de energía y vuelve a activar la detección.

## Antes de empezar

1. Asegúrate de que el dispositivo esté encendido y de que puedas iniciar sesión en su interfaz web.
2. Ten preparado el disco que quieres probar.

## Pasos para arreglarlo

1. Descarga el script: haz clic en [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh) y guárdalo en tu ordenador.
2. Súbelo a Files: abre la app Files en ZimaOS y sube el `sata-lpm-fix-install.sh` descargado al directorio raíz del almacenamiento (se guardará en `/DATA/`).
3. Abre la terminal web: ve a Ajustes → General → Modo de desarrollador, activa el interruptor SSH y haz clic en **Web-based terminal**.

![Pestaña General de Ajustes de ZimaOS con el botón View del modo de desarrollador](/images/zimablade-sata-hot-plug-fix/developer-mode.webp)

![Página del modo de desarrollador con el acceso SSH activado y la flecha de la terminal web resaltada](/images/zimablade-sata-hot-plug-fix/enable-ssh.webp)

4. Inicia sesión: introduce tu cuenta y contraseña de ZimaOS (no aparecerá nada en pantalla mientras escribes la contraseña — es normal).

![Solicitud de inicio de sesión de la terminal web mostrando "Wave login:"](/images/zimablade-sata-hot-plug-fix/terminal-login.webp)

5. Ejecuta el script: pega el siguiente comando y pulsa Enter:

```bash
sudo bash /DATA/sata-lpm-fix-install.sh
```

Cuando veas "Installation complete", el arreglo estará listo.

![Salida de la terminal tras ejecutar el script, mostrando el mensaje "Installation complete" y el servicio habilitado](/images/zimablade-sata-hot-plug-fix/install-complete.webp)

## Descargar el script

- [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh)

## Notas importantes

{% note warn Ejecutar solo una vez %}
El arreglo solo necesita instalarse una vez. El archivo del script que subiste puede eliminarse después; no afecta al arreglo.
{% endnote %}

- **El hot-plug requiere un disco conectado en el primer arranque**: tras instalar el arreglo, el dispositivo debe arrancar en frío con al menos un disco ya conectado al puerto SATA. Una vez que haya arrancado con un disco conectado, el hot-plug (quitar y volver a insertar discos) funciona con normalidad. Si el puerto está vacío en el arranque, un disco insertado más tarde puede no detectarse hasta el siguiente reinicio.

## ¿Necesitas ayuda?

Si tienes algún problema, no dudes en unirte a la **comunidad de Discord de ZimaSpace**. Nuestro equipo y los miembros de la comunidad estarán encantados de ayudarte.

👉 [Únete al Discord de ZimaSpace](https://discord.gg/f9nzbmpMtU)
