---
title: Guia para corrigir o hot-plug SATA do ZimaBlade
description: "Corrija a deteção de discos SATA no ZimaBlade com ZimaOS: um script de um clique que desativa a gestão de energia da ligação SATA para que os discos inseridos a quente sejam detetados."
type: Docs
tip: Não remova este bloco de Front Matter. O campo description é utilizado como resumo do artigo; se ficar vazio, será utilizado o primeiro parágrafo.
---

Este guia aplica-se a um ZimaBlade com ZimaOS em que um disco SATA inserido não é detetado (remover o disco funciona, mas inseri-lo não faz nada).

## Porque é que isto acontece

Quando insere um disco SATA num ZimaBlade enquanto este está em funcionamento, o sistema pode não o detetar. Isto acontece porque o modo de poupança de energia do disco coloca o seu controlador em "suspensão", pelo que perde o sinal de inserção do novo disco. O script de um clique abaixo desativa este modo de poupança de energia e volta a ativar a deteção.

## Antes de começar

1. Certifique-se de que o dispositivo está ligado e de que consegue iniciar sessão na sua interface web.
2. Tenha o disco que pretende testar preparado.

## Passos de correção

1. Descarregue o script: clique em [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh) e guarde-o no seu computador.
2. Carregue para Files: abra a app Files no ZimaOS e carregue o `sata-lpm-fix-install.sh` descarregado para o diretório raiz do armazenamento (será guardado em `/DATA/`).
3. Abra o terminal web: vá a Definições → Geral → Modo de programador, ative o interruptor SSH e clique em **Web-based terminal**.

![Separador Geral das Definições do ZimaOS com o botão View do modo de programador](/images/zimablade-sata-hot-plug-fix/developer-mode.webp)

![Página do modo de programador com o acesso SSH ativado e a seta do terminal web em destaque](/images/zimablade-sata-hot-plug-fix/enable-ssh.webp)

4. Inicie sessão: introduza a sua conta e palavra-passe do ZimaOS (não aparecerá nada no ecrã enquanto escreve a palavra-passe — isto é normal).

![Pedido de início de sessão do terminal web a mostrar "Wave login:"](/images/zimablade-sata-hot-plug-fix/terminal-login.webp)

5. Execute o script: cole o comando abaixo e prima Enter:

```bash
sudo bash /DATA/sata-lpm-fix-install.sh
```

Quando vir "Installation complete", a correção está concluída.

![Saída do terminal após executar o script, mostrando a mensagem "Installation complete" e o serviço ativado](/images/zimablade-sata-hot-plug-fix/install-complete.webp)

## Descarregar o script

- [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh)

## Notas importantes

{% note warn Executar apenas uma vez %}
A correção só precisa de ser instalada uma vez. O ficheiro do script que carregou pode ser eliminado depois — não afeta a correção.
{% endnote %}

- **O hot-plug requer um disco ligado no primeiro arranque**: após instalar a correção, o dispositivo deve arrancar a frio com pelo menos um disco já ligado à porta SATA. Depois de arrancar com um disco ligado, o hot-plug (remover e voltar a inserir discos) funciona normalmente. Se a porta estiver vazia no arranque, um disco inserido mais tarde pode não ser detetado até ao reinício seguinte.

## Precisa de ajuda?

Se encontrar algum problema, não hesite em juntar-se à **comunidade Discord da ZimaSpace**. A nossa equipa e os membros da comunidade terão todo o gosto em ajudar.

👉 [Junte-se ao Discord da ZimaSpace](https://discord.gg/f9nzbmpMtU)
