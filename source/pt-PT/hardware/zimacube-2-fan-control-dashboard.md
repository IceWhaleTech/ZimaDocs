---
title: Controlar as ventoinhas de refrigeração dos discos rígidos (ZimaCube 2 / ZimaCube 2 Pro)
description: "Painel de gestão de dispositivos temporário para o ZimaCube 2 e o ZimaCube 2 Pro: instale-o com um comando de uma linha para ver e controlar as ventoinhas de refrigeração dos discos rígidos."
type: Docs
tip: Não remova este bloco de Front Matter. O campo description é utilizado como resumo do artigo; se ficar vazio, será utilizado o primeiro parágrafo.
---

{% note info Aplica-se a %}
ZimaCube 2 e ZimaCube 2 Pro. Os modelos ZimaCube de primeira geração **não** suportam a gestão das ventoinhas dos discos rígidos.
{% endnote %}

{% note warn Temporário %}
O controlo das ventoinhas dos discos rígidos está atualmente em testes e é disponibilizado através de um **Painel de gestão de dispositivos** temporário na WebUI do ZimaOS. Está prevista uma app dedicada para a versão final.
{% endnote %}

## Instalar o Painel de gestão de dispositivos

1. Abra o terminal web no seu ZimaOS (Definições → Geral → Modo de programador, ative o interruptor SSH e clique em **Web-based terminal**).

![Separador Geral das Definições do ZimaOS com o botão View do modo de programador](/images/zimacube-2-fan-control-dashboard/developer-mode.webp)

![Página do modo de programador com o acesso SSH ativado e a seta do terminal web em destaque](/images/zimacube-2-fan-control-dashboard/enable-ssh.webp)

2. Inicie sessão: introduza a sua conta e palavra-passe do ZimaOS (não aparecerá nada no ecrã enquanto escreve a palavra-passe — isto é normal).

![Pedido de início de sessão do terminal web a mostrar "Wave login:"](/images/zimacube-2-fan-control-dashboard/terminal-login.webp)

3. Execute o script: cole o comando abaixo e prima Enter:

```bash
curl -fsSL https://tools.zimaos.com/install-zimaos-device-management-dashboard.sh | sudo bash
```

Aguarde a conclusão da instalação. Quando terminar, verá o novo software no painel.

## Controlar as ventoinhas

Quando a instalação estiver concluída, abra o **Painel de gestão de dispositivos** na WebUI do ZimaOS para ver e controlar as ventoinhas dos discos rígidos.

![Painel de gestão de dispositivos a mostrar a velocidade das ventoinhas da placa posterior, o estado dos discos e a utilização do sistema de ficheiros](/images/zimacube-2-fan-control-dashboard/dashboard.webp)

## Precisa de ajuda?

Se encontrar algum problema durante a instalação ou utilização, ou se tiver sugestões ou comentários, envie-nos. Obrigado pela sua ajuda e apoio.

👉 [Junte-se ao Discord da ZimaSpace](https://discord.gg/f9nzbmpMtU)
