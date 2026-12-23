---
title: Cómo cambiar Emby a la imagen oficial de Docker en ZimaOS
seo_title: "Cambiar Emby a la imagen oficial de Docker en ZimaOS"
description: "Cambia tu contenedor de Emby en ZimaOS de linuxserver/emby a la imagen oficial de Docker emby/embyserver manteniendo los mapeos de /config y de las carpetas multimedia."
type: Docs
author: Vicky
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

## Antes de empezar

Asegúrate de que puedes editar la configuración de la aplicación de Emby y de que tu dispositivo tiene acceso a Docker Hub.

Anota el nombre de la imagen actual, la etiqueta, los mapeos de volúmenes, las variables de entorno y la configuración de red. Después, detén Emby y haz una copia de seguridad de la carpeta del host mapeada en `/config`. Esta carpeta contiene la configuración del servidor, las cuentas de usuario, la base de datos y los metadatos.

Emby no estará disponible temporalmente mientras se aplica el cambio, así que elige un momento en el que nadie esté reproduciendo contenido.

## 1. Abre la configuración de la aplicación de Emby

En el panel de ZimaOS, abre el menú de **Emby** y selecciona **Settings**. El texto exacto del menú puede variar según la versión de ZimaOS.

En la ventana **Edit Emby**, selecciona la pestaña **Form**. En **Service configuration**, selecciona el servicio `emby` y localiza **Image name**.

![Pestaña Form de Edit Emby en ZimaOS con el campo Image name resaltado y configurado como linuxserver/emby](/images/app-store/emby-official-image-current-name.webp)

En la captura de pantalla anterior, este campo contiene:

```text
linuxserver/emby
```

## 2. Cambia el nombre de la imagen y la etiqueta

Cambia **Image name** a:

```text
emby/embyserver
```

Comprueba también el campo **Tag**. Para usar la última versión estable, introduce:

| Campo | Valor |
| --- | --- |
| Image name | `emby/embyserver` |
| Tag | `latest` |

Si prefieres una versión específica, elige una etiqueta disponible en el [repositorio oficial de la imagen](https://hub.docker.com/r/emby/embyserver/tags). Evita seleccionar una versión de Emby Server anterior a la que utiliza actualmente tu configuración.

![Pestaña Form de Edit Emby en ZimaOS con Image name configurado como emby/embyserver y Tag configurado como latest](/images/app-store/emby-official-image-updated-tag.webp)

## 3. Revisa la configuración del contenedor

Antes de guardar, comprueba los siguientes ajustes:

- **Carpeta de configuración:** Mantén la misma carpeta del host mapeada en `/config`.
- **Carpetas multimedia:** Conserva tanto las rutas del host como las rutas dentro del contenedor para que Emby pueda seguir encontrando tus bibliotecas.
- **Permisos:** Si Emby no puede guardar metadatos, pósteres o copias de seguridad después del cambio, sigue [Solucionar los permisos de escritura de Emby en ZimaOS](./fix-emby-write-permissions) para comprobar y corregir los permisos de las carpetas.

## 4. Guarda y verifica

Haz clic en **Save** y espera a que ZimaOS descargue la imagen y aplique los cambios.

Cuando Emby esté en ejecución, ábrelo desde el panel y confirma que:

- Tu cuenta existente y tus bibliotecas multimedia son accesibles.
- Un archivo multimedia se reproduce correctamente.
- La transcodificación por hardware funciona, si la utilizabas anteriormente.

Si Emby abre inesperadamente el asistente de configuración inicial, detente y comprueba el mapeo y los permisos de `/config` antes de crear un nuevo servidor.

Si la descarga de la imagen falla, comprueba el nombre de la imagen, la etiqueta y la conexión con Docker Hub. Si Emby se inicia pero no puede acceder a tu contenido multimedia, revisa los mapeos de carpetas y la configuración de permisos.
