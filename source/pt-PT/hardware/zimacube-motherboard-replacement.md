---
title: Guia de substituição da placa-mãe do ZimaCube
description: "Guia passo a passo para remover a placa-mãe antiga do ZimaCube e instalar uma nova, incluindo ferramentas, notas de segurança, desconexão dos cabos, transferência de componentes e verificação após a substituição."
type: Docs
tip: Não remova este bloco de Front Matter. O campo description é utilizado como resumo do artigo; se ficar vazio, será utilizado o primeiro parágrafo.
---

Este guia aplica-se à série ZimaCube e explica como remover a placa-mãe antiga e instalar uma nova. Siga os passos pela ordem indicada. O dissipador da CPU, os módulos de memória e o SSD M.2 são removidos da placa antiga e instalados na nova.

## Ferramentas necessárias

- Chave de fendas Phillips M3 (para os parafusos da placa-mãe e do chassis)
- Chave hexagonal H2 (para os parafusos dos painéis laterais)
- Pinça ou espátula de plástico (recomendado, para abrir o painel com clipes e desligar conectores pequenos)

## Notas importantes

{% note warn Desligue e descarregue a energia %}
Antes de substituir a placa-mãe, desligue o dispositivo e retire o cabo de alimentação. Aguarde cerca de 30 segundos para que a energia residual se dissipe, de modo a evitar choques elétricos ou danos nos componentes.
{% endnote %}

{% note warn Proteção ESD %}
Toque numa superfície metálica ou use uma pulseira antiestática antes de manusear os componentes, para evitar danificar a placa-mãe.
{% endnote %}

- Os parafusos de locais diferentes podem ter comprimentos diferentes. Mantenha-os organizados para que cada um volte ao lugar correto.
- Os cabos planos (FPC) são frágeis. Descole a fita, levante os trincos e ligue ou desligue com cuidado para evitar rasgar o cabo ou partir um trinco.
- Ao ligar ou desligar conectores, segure o conector em si. Nunca puxe pelos fios.
- Os cabos planos têm uma orientação única. Tire uma fotografia para registar a orientação antes de os remover, alinhe com o encaixe ao reinstalar e nunca force um conector que não encaixe.
- Tire fotografias do percurso dos cabos e da posição dos conectores antes de os desligar, para poder voltar a ligar tudo no mesmo sítio.
- Manuseie a placa-mãe pelas margens e evite tocar nos contactos dourados ou nos componentes.

## Passos de desmontagem

### 1. Desligue o dispositivo

1. Desligue o dispositivo e retire o cabo de alimentação.
2. Aguarde cerca de 30 segundos para que a energia residual se dissipe.

### 2. Abra a tampa superior e remova o defletor frontal

1. Remova os parafusos de fixação de ambos os lados do chassis e, em seguida, levante a tampa superior.

![Painel lateral com os quatro parafusos de fixação marcados com caixas vermelhas](/images/zimacube-motherboard-replacement/top-cover-screws.webp)

2. Depois de remover o painel frontal do chassis, desaperte os quatro parafusos mostrados na figura e retire o defletor para reservar espaço para a remoção da placa-mãe que se segue.

![Tampa superior removida e painel frontal desmontado, com os quatro parafusos do defletor marcados com caixas vermelhas](/images/zimacube-motherboard-replacement/front-baffle-screws.webp)

### 3. Desligue todos os cabos da placa-mãe

Desligue cuidadosamente os cabos conforme mostrado no diagrama — segure cada conector em vez de puxar o cabo e desaperte os parafusos indicados.

![Placa-mãe com caixas vermelhas a marcar o conector do cabo plano, o conector de alimentação e os parafusos de fixação](/images/zimacube-motherboard-replacement/disconnect-cables.webp)

### 4. Remova a placa-mãe antiga e transfira os componentes

1. Levante cuidadosamente a placa-mãe antiga para fora do chassis.
2. Remova o dissipador da CPU, os módulos de memória e o SSD M.2 da placa-mãe antiga e coloque-os de lado sobre uma superfície livre de eletricidade estática.

![A placa-mãe removida com caixas vermelhas a marcar os orifícios dos parafusos, a pilha de botão e os conectores](/images/zimacube-motherboard-replacement/remove-old-motherboard.webp)

## Instale a nova placa-mãe

### 1. Instale a nova placa-mãe

1. Coloque a nova placa-mãe na posição, alinhando os orifícios dos parafusos e as portas de E/S traseiras com as aberturas do chassis.
2. Fixe-a com os parafusos da placa-mãe.

### 2. Volte a instalar o dissipador, a memória e o SSD

Instale o SSD M.2, os módulos de memória e o dissipador da CPU na nova placa-mãe.

### 3. Volte a ligar todos os cabos

1. Volte a ligar cada cabo na posição original, usando como referência as fotografias que tirou. Alinhe os cabos planos com o encaixe e nunca force um conector.

### 4. Volte a montar o chassis

1. Volte a instalar a placa de proteção.
2. Encaixe novamente o painel frontal superior no lugar.
3. Volte a colocar a tampa superior e aperte os parafusos de ambos os lados do chassis.

### 5. Ligue e verifique

1. Ligue a alimentação, ligue o dispositivo e confirme que o sistema arranca normalmente, que as ventoinhas giram e que todos os discos são detetados.
