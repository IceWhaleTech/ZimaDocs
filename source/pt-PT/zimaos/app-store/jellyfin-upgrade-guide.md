---
title: Guia de atualização do Jellyfin (ZimaOS · GPU NVIDIA)
description: "Guia passo a passo para atualizar o Jellyfin (versão com GPU NVIDIA) no ZimaOS de 10.10.6 para 12.x, passando pelas versões intermédias necessárias para evitar falhas na migração da base de dados."
type: Docs
tip: Não remova este bloco de Front Matter. O campo description é utilizado como resumo do artigo; se ficar vazio, será utilizado o primeiro parágrafo.
---

Este guia aplica-se ao Jellyfin instalado a partir da App Store no ZimaOS (versão com GPU NVIDIA, diretório da app `jellyfin-nvidia`, imagem `linuxserver/jellyfin`, porta web 8097).

## Porquê atualizações em "degraus"

O Jellyfin 12.x executa uma **migração irreversível da base de dados** no primeiro arranque. Se saltar diretamente de uma versão muito antiga (por exemplo, 10.10.6) para a 12.x, a migração atravessa as alterações de esquema de várias versões, o que pode facilmente falhar ou até corromper a base de dados da sua biblioteca multimédia.

Por isso, deve primeiro atualizar para as versões intermédias "degraus", deixando que a base de dados complete passo a passo as alterações de esquema de cada versão, antes de avançar finalmente para a 12.x.

## Caminho de atualização

| Ordem | Versão | Descrição |
|-|-|-|
| Ponto de partida | 10.10.6 (ou anterior) | Versão atualmente em execução |
| Degrau 1 | 10.10.7 | Conclui a migração dentro da 10.10.x |
| Degrau 2 | 10.11.11 | Conclui a migração da 10.11.x |
| Final | 12.4ubu2604-ls57 | Versão final de destino |

{% note info A versão é lida do contentor em execução %}
O script lê a **versão atualmente em execução no contentor** (e não a versão escrita no ficheiro compose), pelo que, mesmo que a linha da imagem no compose esteja desatualizada, não irá saltar por engano um degrau necessário.
{% endnote %}

## Antes de começar

1. Mantenha-se ligado à internet: a atualização descarrega novas imagens.
2. Liberte espaço em disco: o script irá empacotar e fazer cópia de segurança do diretório de configuração (incluindo a base de dados).

## Passos de atualização

1. Descarregue o script: clique em [jellyfin-upgrade.sh](/docs/downloads/jellyfin-upgrade.sh) e guarde-o no seu computador.
2. Carregue para Files: abra a app Files no ZimaOS e carregue o `jellyfin-upgrade.sh` descarregado para o diretório raiz do armazenamento.
3. Abra o terminal baseado na web: vá a Definições → Geral → Modo de programador, ative o interruptor SSH e clique em **Web-based terminal** para entrar no terminal baseado na web.

![Separador Geral das Definições do ZimaOS com o botão View do modo de programador](/images/jellyfin-upgrade-guide/developer-mode.webp)

![Página do modo de programador com o acesso SSH ativado e a seta do terminal web em destaque](/images/jellyfin-upgrade-guide/enable-ssh.webp)

4. Inicie sessão: use a sua conta e palavra-passe do ZimaOS (não aparecerá nada no ecrã enquanto escreve a palavra-passe — isto é normal).

![Pedido de início de sessão do terminal web a mostrar "Wave login:"](/images/jellyfin-upgrade-guide/terminal-login.webp)

5. Execute o script: cole o comando abaixo e prima Enter:

```bash
sudo bash /DATA/jellyfin-upgrade.sh
```

O script fará automaticamente uma cópia de segurança da configuração (incluindo a base de dados) e depois atualizará passo a passo por 10.10.7 → 10.11.11 → 12.4, sem necessidade de mais ações.

## Descarregar o script

- [jellyfin-upgrade.sh](/docs/downloads/jellyfin-upgrade.sh)

## Notas importantes

{% note warn A migração é irreversível %}
A migração da base de dados da 12.x é **irreversível**: certifique-se de deixar o script terminar as cópias de segurança antes de continuar e não o interrompa a meio.
{% endnote %}

- **Bibliotecas grandes demoram mais a migrar**: se a sua biblioteca multimédia for grande, um passo concreto pode demorar vários minutos a ficar pronto; o script espera até 10 minutos por passo.

## Precisa de ajuda?

Se encontrar algum problema ao atualizar o Jellyfin no ZimaOS, não hesite em juntar-se à **comunidade Discord da ZimaSpace**. A nossa equipa e os membros da comunidade terão todo o gosto em ajudar.

👉 [Junte-se ao Discord da ZimaSpace](https://discord.gg/f9nzbmpMtU)
