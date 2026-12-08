---
title: Controlar los ventiladores de refrigeración de los discos duros (ZimaCube 2 / ZimaCube 2 Pro)
description: "Panel de administración de dispositivos temporal para el ZimaCube 2 y el ZimaCube 2 Pro: instálalo con un comando de una línea para ver y controlar los ventiladores de refrigeración de los discos duros."
type: Docs
tip: No elimines este bloque de Front Matter. El campo description se utiliza como resumen del artículo; si se deja vacío, se utilizará el primer párrafo.
---

{% note info Aplica a %}
ZimaCube 2 y ZimaCube 2 Pro. Los modelos ZimaCube de primera generación **no** admiten la gestión de los ventiladores de los discos duros.
{% endnote %}

{% note warn Temporal %}
El control de los ventiladores de los discos duros está actualmente en pruebas y se ofrece mediante un **Panel de administración de dispositivos** temporal en la WebUI de ZimaOS. Para la versión final está prevista una app dedicada.
{% endnote %}

## Instalar el Panel de administración de dispositivos

1. Abre la terminal web en tu ZimaOS (Ajustes → General → Modo de desarrollador, activa el interruptor SSH y haz clic en **Web-based terminal**).

![Pestaña General de Ajustes de ZimaOS con el botón View del modo de desarrollador](/images/zimacube-2-fan-control-dashboard/developer-mode.webp)

![Página del modo de desarrollador con el acceso SSH activado y la flecha de la terminal web resaltada](/images/zimacube-2-fan-control-dashboard/enable-ssh.webp)

2. Inicia sesión: introduce tu cuenta y contraseña de ZimaOS (no aparecerá nada en pantalla mientras escribes la contraseña — es normal).

![Solicitud de inicio de sesión de la terminal web mostrando "Wave login:"](/images/zimacube-2-fan-control-dashboard/terminal-login.webp)

3. Ejecuta el script: pega el siguiente comando y pulsa Enter:

```bash
curl -fsSL https://tools.zimaos.com/install-zimaos-device-management-dashboard.sh | sudo bash
```

Espera a que termine la instalación. Una vez completada, verás el nuevo software en el panel.

## Controlar los ventiladores

Una vez completada la instalación, abre el **Panel de administración de dispositivos** en la WebUI de ZimaOS para ver y controlar los ventiladores de los discos duros.

![Panel de administración de dispositivos que muestra la velocidad de los ventiladores de la placa posterior, el estado de los discos y el uso del sistema de archivos](/images/zimacube-2-fan-control-dashboard/dashboard.webp)

## ¿Necesitas ayuda?

Si tienes algún problema durante la instalación o el uso, o si tienes sugerencias o comentarios, envíanoslos. Gracias por tu ayuda y apoyo.

👉 [Únete al Discord de ZimaSpace](https://discord.gg/f9nzbmpMtU)
