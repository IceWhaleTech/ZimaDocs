---
title: Guía de actualización de Jellyfin (ZimaOS · GPU NVIDIA)
description: "Guía paso a paso para actualizar Jellyfin (versión con GPU NVIDIA) en ZimaOS de 10.10.6 a 12.x pasando por las versiones intermedias necesarias, evitando fallos en la migración de la base de datos."
type: Docs
tip: No elimines este bloque de Front Matter. El campo description se utiliza como resumen del artículo; si se deja vacío, se utilizará el primer párrafo.
---

Esta guía se aplica a Jellyfin instalado desde la App Store en ZimaOS (versión con GPU NVIDIA, directorio de la app `jellyfin-nvidia`, imagen `linuxserver/jellyfin`, puerto web 8097).

## Por qué son necesarias las actualizaciones "escalonadas"

Jellyfin 12.x realiza una **migración de base de datos irreversible** en el primer arranque. Si saltas directamente de una versión muy antigua (por ejemplo, 10.10.6) a 12.x, la migración cruza los cambios de esquema de varias versiones, lo que puede fallar fácilmente o incluso corromper tu base de datos de la biblioteca multimedia.

Por eso primero debes actualizar a las versiones intermedias "escalonadas", dejando que la base de datos complete paso a paso los cambios de esquema de cada versión, antes de pasar finalmente a 12.x.

## Ruta de actualización

| Orden | Versión | Descripción |
|-|-|-|
| Punto de partida | 10.10.6 (o anterior) | Versión actual en ejecución |
| Escalón 1 | 10.10.7 | Completa la migración dentro de 10.10.x |
| Escalón 2 | 10.11.11 | Completa la migración de 10.11.x |
| Final | 12.4ubu2604-ls57 | Versión final de destino |

{% note info La versión se lee del contenedor en ejecución %}
El script lee la **versión que se está ejecutando actualmente en el contenedor** (no la versión escrita en el archivo compose), por lo que, aunque la línea de imagen del compose esté desactualizada, no se saltará por error un escalón necesario.
{% endnote %}

## Antes de empezar

1. Mantén la conexión a internet: la actualización descarga nuevas imágenes.
2. Libera espacio en disco: el script empaquetará y hará una copia de seguridad del directorio de configuración (incluida la base de datos).

## Pasos de actualización

1. Descarga el script: haz clic en [jellyfin-upgrade.sh](/docs/downloads/jellyfin-upgrade.sh) y guárdalo en tu ordenador.
2. Súbelo a Files: abre la app Files en ZimaOS y sube el `jellyfin-upgrade.sh` descargado al directorio raíz del almacenamiento.
3. Abre la terminal web: ve a Ajustes → General → Modo de desarrollador, activa el interruptor SSH y haz clic en **Web-based terminal** para entrar en la terminal web.

![Pestaña General de Ajustes de ZimaOS con el botón View del modo de desarrollador](/images/jellyfin-upgrade-guide/developer-mode.webp)

![Página del modo de desarrollador con el acceso SSH activado y la flecha de la terminal web resaltada](/images/jellyfin-upgrade-guide/enable-ssh.webp)

4. Inicia sesión: usa tu cuenta y contraseña de ZimaOS (no aparecerá nada en pantalla mientras escribes la contraseña — es normal).

![Solicitud de inicio de sesión de la terminal web mostrando "Wave login:"](/images/jellyfin-upgrade-guide/terminal-login.webp)

5. Ejecuta el script: pega el siguiente comando y pulsa Enter:

```bash
sudo bash /DATA/jellyfin-upgrade.sh
```

El script hará automáticamente una copia de seguridad de la configuración (incluida la base de datos) y luego actualizará paso a paso por 10.10.7 → 10.11.11 → 12.4, sin más acción necesaria.

## Descargar el script

- [jellyfin-upgrade.sh](/docs/downloads/jellyfin-upgrade.sh)

## Notas importantes

{% note warn La migración es irreversible %}
La migración de la base de datos de 12.x es **irreversible**: asegúrate de dejar que el script termine sus copias de seguridad antes de continuar y no lo interrumpas a medias.
{% endnote %}

- **Las bibliotecas grandes tardan más en migrar**: si tu biblioteca multimedia es grande, un paso concreto puede tardar varios minutos en estar listo; el script espera hasta 10 minutos por paso.

## ¿Necesitas ayuda?

Si tienes algún problema al actualizar Jellyfin en ZimaOS, no dudes en unirte a la **comunidad de Discord de ZimaSpace**. Nuestro equipo y los miembros de la comunidad estarán encantados de ayudarte.

👉 [Únete al Discord de ZimaSpace](https://discord.gg/f9nzbmpMtU)
