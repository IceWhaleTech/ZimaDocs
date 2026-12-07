---
title: ¿Cómo activar la transcodificación por hardware de Jellyfin en ZimaBoard 2?
seo_title: "Transcodificación por hardware de Jellyfin en ZimaBoard 2: configurar Intel Quick Sync"
description: "Activa la transcodificación por hardware Intel Quick Sync para la app Jellyfin en ZimaBoard 2 con ZimaOS: los ajustes que funcionan en el Intel N150 y cómo comprobar que se usa la GPU."
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---
## Introducción

Jellyfin convierte un vídeo (lo transcodifica) cuando un cliente no puede reproducir el formato original o necesita una tasa de bits menor. En la CPU esto es lento y a menudo falla con 4K. El Intel N150 de ZimaBoard 2 tiene una GPU integrada con Intel Quick Sync Video, que hace este trabajo por hardware con poco consumo.

Con la app Jellyfin de la App Store de ZimaOS, **no hay que cambiar nada en el contenedor**: el contenedor se llama `jellyfin` y guarda sus ajustes en `/DATA/AppData/jellyfin/config`. Solo hay que cambiar los ajustes del propio Jellyfin.

Esta guía se probó en ZimaBoard 2 (Intel N150) con ZimaOS 1.8.1. Para instalar Jellyfin, consulta [Cómo ver videos en cualquier lugar con el servidor de medios Jellyfin](./media-server-setup-with-jellyfin).

---
## Lo que ZimaOS ya ofrece

- **La GPU.** El N150 tiene una GPU Intel UHD Graphics (Alder Lake-N).
- **El firmware.** El controlador i915 del kernel carga el firmware GuC y HuC, que necesita el codificador de bajo consumo.
- **El dispositivo.** La app Jellyfin ya pasa `/dev/dri` al contenedor, así que Jellyfin puede acceder a la GPU.
- **El controlador.** La compilación de FFmpeg de Jellyfin (jellyfin-ffmpeg) incluye el controlador VA-API iHD de Intel. Lo incluyen tanto la imagen de la App Store (`linuxserver/jellyfin`) como la imagen oficial `jellyfin/jellyfin`.

Para comprobar el firmware, ejecuta esto por SSH:

```bash
dmesg | grep -E 'GuC|HuC'
# i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
# i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
```

---
## Paso 1 – Configurar la transcodificación en Jellyfin

Abre Jellyfin como administrador y ve a **Dashboard → Playback → Transcoding** (Panel de control → Reproducción → Transcodificación). Configura:

| Ajuste | Valor | Por qué |
|---|---|---|
| **Hardware acceleration** | Intel QuickSync (QSV) | La mejor opción para GPU Intel |
| **QSV Device** | Dejar vacío | Solo hay una GPU |
| **Enable hardware decoding for** | H264, HEVC, MPEG2, VP9, AV1 | El N150 los decodifica todos por hardware |
| **HEVC 10bit**, **VP9 10bit**, **HEVC RExt** | Activado | Para fuentes de 10 bits y HDR |
| **Enable Intel Low-Power H.264 hardware encoder** | Activado | El N150 codifica en modo de bajo consumo; ZimaOS carga el firmware HuC que necesita |
| **Enable Intel Low-Power HEVC hardware encoder** | Activado | Igual que arriba |
| **Enable hardware encoding** | Activado | |
| **Allow encoding in HEVC format** | Activado (opcional) | Para clientes que reproducen HEVC |
| **Allow encoding in AV1 format** | **Desactivado** | El N150 decodifica AV1 pero no puede codificarlo |
| **Enable VPP Tone mapping** | Activado | Convierte HDR a SDR en la GPU |
| **Enable Tone mapping** | Desactivado | El mapeo de tonos VPP lo cubre en esta GPU |
| **Enable throttling** y **Enable segment deletion** | Activado | Menos trabajo y menos espacio en disco para las reproducciones en pausa |

Haz clic en **Save** al final de la página.

---
## Paso 2 – Comprobar que se usa la GPU

1. Reproduce una película en un cliente y baja la calidad (por ejemplo, a 720p a 4 Mbps) para que Jellyfin tenga que transcodificar.
2. Abre el **Dashboard**. La sesión activa debe indicar **Transcoding**.
3. Abre el `FFmpeg.Transcode-*.log` más reciente en `/DATA/AppData/jellyfin/config/log/`. La línea de comandos debe usar `h264_qsv` o `hevc_qsv`. Si usa `libx264` o `libx265`, Jellyfin está transcodificando en la CPU.

Para probar el codificador sin una película, ejecuta esto por SSH. Codifica 5 segundos de una imagen de prueba con el codificador HEVC de bajo consumo:

```bash
docker exec jellyfin /usr/lib/jellyfin-ffmpeg/ffmpeg -hide_banner -v error \
  -init_hw_device vaapi=va:/dev/dri/renderD128 -init_hw_device qsv=qs@va -filter_hw_device qs \
  -f lavfi -i testsrc2=size=1920x1080:rate=30 -t 5 \
  -vf 'format=nv12,hwupload=extra_hw_frames=64' -c:v hevc_qsv -low_power 1 -f null - && echo QSV-OK
```

`QSV-OK` sin errores significa que el codificador por hardware funciona.

---
## Solución de problemas

| Problema | Causa y solución |
|---|---|
| `Failed to initialise VAAPI` o `Device creation failed` | `/dev/dri` no está en el contenedor. Añade `/dev/dri` como dispositivo en los ajustes de la app y reinicia la app. |
| Errores solo con las opciones de bajo consumo activadas | Falta la línea HuC en `dmesg`. Desactiva las dos opciones de bajo consumo: la codificación es más lenta, pero funciona. |
| Errores al codificar AV1 | Desactiva **Allow encoding in AV1 format**. El N150 no tiene codificador AV1. |
| La reproducción sigue entrecortada | Revisa el registro de transcodificación del Paso 2. Si muestra `libx264`, los ajustes no se guardaron. |
