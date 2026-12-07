---
title: Como ativar a transcodificação por hardware do Jellyfin na ZimaBoard 2?
seo_title: "Transcodificação por hardware do Jellyfin na ZimaBoard 2: configurar o Intel Quick Sync"
description: "Ative a transcodificação por hardware Intel Quick Sync na aplicação Jellyfin da ZimaBoard 2 com ZimaOS: as definições que funcionam no Intel N150 e como confirmar que a GPU é utilizada."
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---
## Introdução

O Jellyfin converte um vídeo (transcodifica-o) quando um cliente não consegue reproduzir o formato original ou precisa de uma taxa de bits menor. No CPU isto é lento e falha muitas vezes com 4K. O Intel N150 da ZimaBoard 2 tem uma GPU integrada com Intel Quick Sync Video, que faz este trabalho por hardware com pouco consumo.

Com a aplicação Jellyfin da App Store do ZimaOS, **não é preciso alterar nada no contentor**: o contentor chama-se `jellyfin` e guarda as definições em `/DATA/AppData/jellyfin/config`. Só é preciso alterar as definições do próprio Jellyfin.

Este guia foi testado na ZimaBoard 2 (Intel N150) com ZimaOS 1.8.1. Para instalar o Jellyfin, consulte [Como assistir vídeos em qualquer lugar com o servidor de mídia Jellyfin](./media-server-setup-with-jellyfin).

---
## O que o ZimaOS já oferece

- **A GPU.** O N150 tem uma GPU Intel UHD Graphics (Alder Lake-N).
- **O firmware.** O controlador i915 do kernel carrega o firmware GuC e HuC, de que o codificador de baixo consumo precisa.
- **O dispositivo.** A aplicação Jellyfin já passa `/dev/dri` para o contentor, por isso o Jellyfin consegue aceder à GPU.
- **O controlador.** A compilação do FFmpeg do Jellyfin (jellyfin-ffmpeg) inclui o controlador VA-API iHD da Intel. Incluem-no tanto a imagem da App Store (`linuxserver/jellyfin`) como a imagem oficial `jellyfin/jellyfin`.

Para verificar o firmware, execute isto por SSH:

```bash
dmesg | grep -E 'GuC|HuC'
# i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
# i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
```

---
## Passo 1 – Configurar a transcodificação no Jellyfin

Abra o Jellyfin como administrador e vá a **Dashboard → Playback → Transcoding** (Painel → Reprodução → Transcodificação). Defina:

| Definição | Valor | Porquê |
|---|---|---|
| **Hardware acceleration** | Intel QuickSync (QSV) | A melhor opção para GPUs Intel |
| **QSV Device** | Deixar vazio | Só existe uma GPU |
| **Enable hardware decoding for** | H264, HEVC, MPEG2, VP9, AV1 | O N150 descodifica todos por hardware |
| **HEVC 10bit**, **VP9 10bit**, **HEVC RExt** | Ativado | Para fontes de 10 bits e HDR |
| **Enable Intel Low-Power H.264 hardware encoder** | Ativado | O N150 codifica em modo de baixo consumo; o ZimaOS carrega o firmware HuC de que precisa |
| **Enable Intel Low-Power HEVC hardware encoder** | Ativado | Igual ao anterior |
| **Enable hardware encoding** | Ativado | |
| **Allow encoding in HEVC format** | Ativado (opcional) | Para clientes que reproduzem HEVC |
| **Allow encoding in AV1 format** | **Desativado** | O N150 descodifica AV1 mas não o consegue codificar |
| **Enable VPP Tone mapping** | Ativado | Converte HDR em SDR na GPU |
| **Enable Tone mapping** | Desativado | O mapeamento de tons VPP já o cobre nesta GPU |
| **Enable throttling** e **Enable segment deletion** | Ativado | Menos trabalho e menos espaço em disco para reproduções em pausa |

Clique em **Save** no fim da página.

---
## Passo 2 – Confirmar que a GPU é utilizada

1. Reproduza um filme num cliente e baixe a qualidade (por exemplo, para 720p a 4 Mbps), para que o Jellyfin tenha de transcodificar.
2. Abra o **Dashboard**. A sessão ativa deve indicar **Transcoding**.
3. Abra o `FFmpeg.Transcode-*.log` mais recente em `/DATA/AppData/jellyfin/config/log/`. A linha de comandos deve usar `h264_qsv` ou `hevc_qsv`. Se usar `libx264` ou `libx265`, o Jellyfin está a transcodificar no CPU.

Para testar o codificador sem um filme, execute isto por SSH. Codifica 5 segundos de uma imagem de teste com o codificador HEVC de baixo consumo:

```bash
docker exec jellyfin /usr/lib/jellyfin-ffmpeg/ffmpeg -hide_banner -v error \
  -init_hw_device vaapi=va:/dev/dri/renderD128 -init_hw_device qsv=qs@va -filter_hw_device qs \
  -f lavfi -i testsrc2=size=1920x1080:rate=30 -t 5 \
  -vf 'format=nv12,hwupload=extra_hw_frames=64' -c:v hevc_qsv -low_power 1 -f null - && echo QSV-OK
```

`QSV-OK` sem erros significa que o codificador por hardware funciona.

---
## Resolução de problemas

| Problema | Causa e solução |
|---|---|
| `Failed to initialise VAAPI` ou `Device creation failed` | `/dev/dri` não está no contentor. Adicione `/dev/dri` como dispositivo nas definições da aplicação e reinicie a aplicação. |
| Erros apenas com as opções de baixo consumo ativadas | Falta a linha HuC no `dmesg`. Desative as duas opções de baixo consumo: a codificação fica mais lenta, mas funciona. |
| Erros ao codificar AV1 | Desative **Allow encoding in AV1 format**. O N150 não tem codificador AV1. |
| A reprodução continua a falhar | Verifique o registo de transcodificação do Passo 2. Se mostrar `libx264`, as definições não foram guardadas. |
