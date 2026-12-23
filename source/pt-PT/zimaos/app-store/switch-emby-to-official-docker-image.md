---
title: Como mudar o Emby para a imagem oficial do Docker em ZimaOS
seo_title: "Mudar o Emby para a imagem oficial do Docker em ZimaOS"
description: "Mude o seu contentor do Emby em ZimaOS de linuxserver/emby para a imagem oficial do Docker emby/embyserver mantendo os mapeamentos de /config e das pastas de multimédia."
type: Docs
author: Vicky
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

## Antes de começar

Certifique-se de que consegue editar as definições da aplicação Emby e de que o seu dispositivo tem acesso ao Docker Hub.

Registe o nome atual da imagem, a etiqueta, os mapeamentos de volumes, as variáveis de ambiente e as definições de rede. Em seguida, pare o Emby e faça uma cópia de segurança da pasta do anfitrião mapeada para `/config`. Esta pasta contém as definições do servidor, as contas de utilizador, a base de dados e os metadados.

O Emby ficará temporariamente indisponível enquanto a alteração é aplicada, pelo que deve escolher uma altura em que ninguém esteja a fazer transmissão.

## 1. Abrir as definições da aplicação Emby

No painel do ZimaOS, abra o menu do **Emby** e selecione **Settings**. A designação exata do menu pode variar consoante a versão do ZimaOS.

Na janela **Edit Emby**, selecione o separador **Form**. Em **Service configuration**, selecione o serviço `emby` e localize **Image name**.

![Separador Form de Edit Emby em ZimaOS com o campo Image name destacado e definido como linuxserver/emby](/images/app-store/emby-official-image-current-name.webp)

Na captura de ecrã acima, este campo contém:

```text
linuxserver/emby
```

## 2. Alterar o nome da imagem e a etiqueta

Altere **Image name** para:

```text
emby/embyserver
```

Verifique também o campo **Tag**. Para utilizar a versão estável mais recente, introduza:

| Campo | Valor |
| --- | --- |
| Image name | `emby/embyserver` |
| Tag | `latest` |

Se preferir uma versão específica, escolha uma etiqueta disponível no [repositório oficial da imagem](https://hub.docker.com/r/emby/embyserver/tags). Evite selecionar uma versão do Emby Server anterior à que está atualmente a utilizar a sua configuração.

![Separador Form de Edit Emby em ZimaOS com Image name definido como emby/embyserver e Tag definido como latest](/images/app-store/emby-official-image-updated-tag.webp)

## 3. Rever as definições do contentor

Antes de guardar, verifique as seguintes definições:

- **Pasta de configuração:** Mantenha a mesma pasta do anfitrião mapeada para `/config`.
- **Pastas de multimédia:** Preserve tanto os caminhos do anfitrião como os caminhos dentro do contentor para que o Emby continue a encontrar as suas bibliotecas.
- **Permissões:** Se o Emby não conseguir guardar metadados, cartazes ou cópias de segurança após a mudança, siga [Corrigir as permissões de escrita do Emby em ZimaOS](./fix-emby-write-permissions) para verificar e corrigir as permissões das pastas.

## 4. Guardar e verificar

Clique em **Save** e aguarde que o ZimaOS transfira a imagem e aplique as alterações.

Assim que o Emby estiver em execução, abra-o a partir do painel e confirme que:

- A sua conta existente e as bibliotecas de multimédia estão acessíveis.
- Um ficheiro multimédia é reproduzido com sucesso.
- A transcodificação por hardware funciona, caso a utilizasse anteriormente.

Se o Emby abrir inesperadamente o assistente de configuração inicial, pare e verifique o mapeamento e as permissões de `/config` antes de criar um novo servidor.

Se a transferência da imagem falhar, verifique o nome da imagem, a etiqueta e a ligação ao Docker Hub. Se o Emby iniciar mas não conseguir aceder aos seus conteúdos multimédia, reveja os mapeamentos de pastas e as definições de permissões.
